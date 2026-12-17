#!/usr/bin/env python3
"""Export every terminology artefact of the guide as flat tables.

For each CodeSystem, ConceptMap and enumerable ValueSet this writes
    input/images/<Type>-<id>.table.csv
    input/images/<Type>-<id>.table.parquet      (only when pyarrow is installed)
plus two packages, terminology-tables-csv.zip and terminology-tables-parquet.zip, and the include
    input/includes/terminology-table-downloads.md
which the Downloads and Terminology Index pages pull in. Files in input/images are copied to the
published site as they are, so every link in the include resolves and is covered by the link checker.

Runs after SUSHI (it reads fsh-generated/resources) and before the IG Publisher. Everything it
writes is generated: do not edit or commit it.

Parquet needs pyarrow. Without it the script writes CSV only and says so, unless
MYCORE_REQUIRE_PARQUET=1 (set in CI), in which case it fails.
"""
import csv, io, json, os, pathlib, re, sys, zipfile, collections

ROOT = pathlib.Path(__file__).resolve().parents[1]
SOURCES = [ROOT / 'fsh-generated/resources', ROOT / 'input/resources-managed', ROOT / 'input/resources-legacy-migrated']
OUT = ROOT / 'input/images'
INC = ROOT / 'input/includes/terminology-table-downloads.md'
PANEL_PREFIX = 'pathology-panel-'
PANEL_TABLE = 'pathology-panels'

try:
    import pyarrow as pa, pyarrow.parquet as pq
    HAVE_PARQUET = True
except Exception:
    HAVE_PARQUET = False

def load():
    found = collections.OrderedDict()
    for src in SOURCES:
        if not src.is_dir(): continue
        for path in sorted(src.glob('*.json')):
            try:
                res = json.loads(path.read_text(encoding='utf-8-sig'))
            except Exception:
                continue
            rt = res.get('resourceType')
            if rt in ('CodeSystem', 'ValueSet', 'ConceptMap') and res.get('id'):
                found.setdefault((rt, res['id']), res)
    return found

def prop_value(p):
    for k, v in p.items():
        if k.startswith('value'):
            if isinstance(v, dict): return v.get('code') or v.get('display') or json.dumps(v, ensure_ascii=False)
            return str(v).lower() if isinstance(v, bool) else str(v)
    return ''

def codesystem_rows(cs):
    rows, columns = [], ['code', 'display', 'definition', 'parent']
    def walk(concepts, parent):
        for c in concepts or []:
            row = {'code': c.get('code', ''), 'display': c.get('display', ''), 'definition': c.get('definition', ''), 'parent': parent}
            for p in c.get('property', []):
                key = p.get('code', '')
                if key in ('code', 'display', 'definition', 'parent'): key = 'property.' + key
                row[key] = (row[key] + ' | ' if row.get(key) else '') + prop_value(p)
                if key not in columns: columns.append(key)
            for d in c.get('designation', []):
                key = 'designation.' + ((d.get('use') or {}).get('code') or d.get('language') or 'other')
                row[key] = (row[key] + ' | ' if row.get(key) else '') + d.get('value', '')
                if key not in columns: columns.append(key)
            rows.append(row)
            walk(c.get('concept'), c.get('code', ''))
    walk(cs.get('concept'), '')
    if not any(r['parent'] for r in rows): columns.remove('parent')
    if not any(r['definition'] for r in rows): columns.remove('definition')
    return columns, rows

def flat_concepts(cs):
    out = collections.OrderedDict()
    def walk(concepts):
        for c in concepts or []:
            out[c['code']] = c; walk(c.get('concept'))
    walk(cs.get('concept'))
    return out

def valueset_rows(vs, all_res, depth=0):
    """Return (rows, None) or (None, reason) when the value set is defined by a rule this script cannot enumerate."""
    rows = []
    compose = vs.get('compose') or {}
    cs_by_url = {r.get('url'): r for (t, _), r in all_res.items() if t == 'CodeSystem'}
    vs_by_url = {r.get('url'): r for (t, _), r in all_res.items() if t == 'ValueSet'}
    for inc in compose.get('include', []):
        for url in inc.get('valueSet', []):
            other = vs_by_url.get(url.split('|')[0])
            if not other or depth > 4: return None, 'imports a value set that is not published here'
            sub, why = valueset_rows(other, all_res, depth + 1)
            if sub is None: return None, why
            rows.extend(sub)
        system = inc.get('system')
        if not system: continue
        local = cs_by_url.get(system)
        if inc.get('concept'):
            names = flat_concepts(local) if local else {}
            for c in inc['concept']:
                rows.append({'system': system, 'code': c['code'], 'display': c.get('display') or (names.get(c['code']) or {}).get('display', '')})
            continue
        if not local or not local.get('concept'):
            return None, 'defined by rule over a terminology not published here'
        concepts = flat_concepts(local)
        keep = list(concepts.values())
        for f in inc.get('filter', []):
            if f.get('op') != '=': return None, 'defined by a filter this export does not evaluate'
            want, prop = str(f.get('value', '')), f.get('property')
            keep = [c for c in keep if any(p.get('code') == prop and prop_value(p) == want for p in c.get('property', []))]
        rows.extend({'system': system, 'code': c['code'], 'display': c.get('display', '')} for c in keep)
    drop = {(e.get('system'), c['code']) for e in compose.get('exclude', []) for c in e.get('concept', [])}
    rows = [r for r in rows if (r['system'], r['code']) not in drop]
    return rows, None

def conceptmap_rows(cm):
    rows = []
    for g in cm.get('group', []):
        for e in g.get('element', []):
            targets = e.get('target') or [{}]
            for t in targets:
                rows.append({'source_system': g.get('source', ''), 'source_code': e.get('code', ''), 'source_display': e.get('display', ''),
                             'target_system': g.get('target', ''), 'target_code': t.get('code', ''), 'target_display': t.get('display', ''),
                             'equivalence': t.get('equivalence', ''), 'comment': t.get('comment', '')})
    return ['source_system', 'source_code', 'source_display', 'target_system', 'target_code', 'target_display', 'equivalence', 'comment'], rows

def write_table(stem, columns, rows, made):
    buf = io.StringIO()
    w = csv.DictWriter(buf, fieldnames=columns, extrasaction='ignore', lineterminator='\n'); w.writeheader()
    for r in rows: w.writerow({c: r.get(c, '') for c in columns})
    (OUT / f'{stem}.table.csv').write_text(buf.getvalue(), encoding='utf-8')
    made['csv'].append(f'{stem}.table.csv')
    if HAVE_PARQUET:
        table = pa.table({c: pa.array([str(r.get(c, '') or '') for r in rows], type=pa.string()) for c in columns})
        pq.write_table(table, OUT / f'{stem}.table.parquet', compression='zstd')
        made['parquet'].append(f'{stem}.table.parquet')

def links(rt, rid, stem, n, title):
    cells = [f'[{title}]({rt}-{rid}.html)', f'`{rid}`', f'{n:,}' if n is not None else ('by rule' if rt == 'ValueSet' else 'not published here'),
             f'[JSON]({rt}-{rid}.json)', f'[XML]({rt}-{rid}.xml)',
             f'[CSV]({stem}.table.csv)' if stem else '—',
             (f'[Parquet]({stem}.table.parquet)' if stem and HAVE_PARQUET else '—')]
    return '| ' + ' | '.join(cells) + ' |'

def main():
    if os.environ.get('MYCORE_REQUIRE_PARQUET') == '1' and not HAVE_PARQUET:
        sys.exit('MYCORE_REQUIRE_PARQUET=1 but pyarrow is not installed. Run: pip install pyarrow')
    OUT.mkdir(parents=True, exist_ok=True); INC.parent.mkdir(parents=True, exist_ok=True)
    for old in list(OUT.glob('*.table.csv')) + list(OUT.glob('*.table.parquet')) + list(OUT.glob('terminology-tables-*.zip')):
        old.unlink()
    res = load()
    made = {'csv': [], 'parquet': []}
    head = '| Artefact | Identifier | Rows | | | | |\n|---|---|---|---|---|---|---|'
    sec = {'CodeSystem': [], 'ValueSet': [], 'ConceptMap': []}
    panel_rows, panel_count = [], 0
    for (rt, rid), r in sorted(res.items(), key=lambda kv: (kv[0][0], (kv[1].get('title') or kv[0][1]).lower())):
        title = (r.get('title') or r.get('name') or rid).replace('|', '-')
        stem = f'{rt}-{rid}'
        if rt == 'CodeSystem':
            if not r.get('concept'):
                sec[rt].append(links(rt, rid, None, None, title)); continue
            cols, rows = codesystem_rows(r); write_table(stem, cols, rows, made); sec[rt].append(links(rt, rid, stem, len(rows), title))
        elif rt == 'ConceptMap':
            cols, rows = conceptmap_rows(r); write_table(stem, cols, rows, made); sec[rt].append(links(rt, rid, stem, len(rows), title))
        else:
            rows, why = valueset_rows(r, res)
            if rid.startswith(PANEL_PREFIX) and rows is not None:
                panel_count += 1
                panel_rows.extend({'valueset': rid, 'valueset_title': title, **x} for x in rows); continue
            if rows is None:
                sec[rt].append(links(rt, rid, None, None, title)); continue
            write_table(stem, ['system', 'code', 'display'], rows, made); sec[rt].append(links(rt, rid, stem, len(rows), title))
    if panel_rows:
        stem = f'ValueSet-{PANEL_TABLE}'
        write_table(stem, ['valueset', 'valueset_title', 'system', 'code', 'display'], panel_rows, made)
        cells = [f'Pathology panel value sets, all {panel_count} in one table', '`pathology-panel-*`', f'{len(panel_rows):,}', '—', '—',
                 f'[CSV]({stem}.table.csv)', (f'[Parquet]({stem}.table.parquet)' if HAVE_PARQUET else '—')]
        sec['ValueSet'].append('| ' + ' | '.join(cells) + ' |')
    for kind in ('csv', 'parquet'):
        if made[kind]:
            with zipfile.ZipFile(OUT / f'terminology-tables-{kind}.zip', 'w', zipfile.ZIP_DEFLATED) as z:
                for name in sorted(made[kind]): z.write(OUT / name, name)
    md = ['<!-- Generated by ig/scripts/export-terminology-tables.py. Do not edit. -->', '',
          'Every artefact can be downloaded one at a time in four formats. **JSON** and **XML** are the FHIR resource, the form a FHIR server or validator loads. '
          '**CSV** and **Parquet** are the same content as a flat table, one row per code or per mapping, for spreadsheets, databases and analytics tools.', '',
          '**Everything in one download:**', '',
          '- [FHIR package](package.tgz), every artefact as FHIR JSON, for validators and FHIR servers',
          '- [All definitions as loose JSON files](definitions.json.zip)',
          '- [All terminology tables as CSV](terminology-tables-csv.zip)']
    md.append('- [All terminology tables as Parquet](terminology-tables-parquet.zip)' if made['parquet'] else '- Parquet tables were not generated in this build.')
    md += ['', 'A value set marked *by rule* is defined by a rule over a terminology this guide does not redistribute (LOINC, SNOMED CT, RadLex and others), so it has no table; its FHIR definition is in the JSON and XML.', '']
    for rt, label in (('CodeSystem', 'Code systems'), ('ValueSet', 'Value sets'), ('ConceptMap', 'Concept maps')):
        md += [f'#### {label}', '', head] + sec[rt] + ['']
    INC.write_text('\n'.join(md), encoding='utf-8')
    print(f'terminology tables: {len(made["csv"])} CSV, {len(made["parquet"])} Parquet' + ('' if HAVE_PARQUET else ' (pyarrow not installed: Parquet skipped)'))

if __name__ == '__main__':
    main()
