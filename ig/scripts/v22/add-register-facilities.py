#!/usr/bin/env python3
"""MY Core 2.2 one-off: extend facility-my-core from the MOH public facility register.

Reads   source/facility-register/facilities_master_2025-12-31.csv
        ig/input/fsh/terminology-termx/CodeSystem-facility-my-core.fsh        (3,370 codes, v2.1.1)
        ig/input/fsh/terminology-termx/CodeSystem-facility-type-my-core.fsh
        ig/input/fsh/terminology-termx/CodeSystem-district-my-core.fsh
Writes  the two CodeSystem FSH files in place, and mappings/facility-additions-2.2.csv (audit trail).

Rules (documented in docs/facility-terminology-provenance.md):
  * Existing concepts are not altered, except PROV-000002 which is retired in favour of 11-10010023.
  * A register code absent from the code system is added as active / Operational, display = register NAMA verbatim.
  * state    : from the register NEGERI label; the combined KL-and-Putrajaya label is split by district label or postcode.
  * district : assigned only when the register label resolves to exactly one district-my-core code, otherwise left absent.
  * facilityType : the register JENIS_FASILITI; existing types are reused where the register label already maps to one.
  * accessionPrefix : a 4-character prefix for every code, derived from the facility code (see prefix_for).
Run from the repository root. Idempotent: running it twice produces the same files.
"""
import csv, hashlib, re, sys, collections, pathlib

ROOT = pathlib.Path(__file__).resolve().parents[3]
TX = ROOT / 'ig/input/fsh/terminology-termx'
REGISTER = ROOT / 'source/facility-register/facilities_master_2025-12-31.csv'
AUDIT = ROOT / 'mappings/facility-additions-2.2.csv'
VERSION = '2.2.0'

CONCEPT = re.compile(r'^\* #(\S+) "((?:[^"\\]|\\.)*)"(?: "((?:[^"\\]|\\.)*)")?\s*$')
PROP_CODE = re.compile(r'^\* #(\S+) \^property\[(?:0|\+)\]\.code = #(\S+)\s*$')
PROP_VAL = re.compile(r'^\* #(\S+) \^property\[=\]\.value(\w+) = (.*)$')

def read_cs(path):
    header, concepts, seen, cur = [], collections.OrderedDict(), False, None
    for line in path.read_text(encoding='utf-8').split('\n'):
        m = CONCEPT.match(line)
        if m:
            seen = True
            concepts[m.group(1)] = {'display': m.group(2), 'definition': m.group(3), 'props': collections.OrderedDict()}
            continue
        if not seen:
            header.append(line); continue
        m = PROP_CODE.match(line)
        if m:
            cur = (m.group(1), m.group(2)); continue
        m = PROP_VAL.match(line)
        if m and cur and cur[0] == m.group(1):
            concepts[m.group(1)]['props'][cur[1]] = (m.group(2), m.group(3)); continue
        if line.strip():
            raise SystemExit(f'Unparsed line in {path.name}: {line[:120]}')
    while header and not header[-1].strip():
        header.pop()
    return header, concepts

def esc(s):
    return s.replace('\\', '\\\\').replace('"', '\\"')

def write_cs(path, header, concepts):
    out = list(header)
    for code in sorted(concepts):
        c = concepts[code]
        line = f'* #{code} "{c["display"]}"'
        if c.get('definition') is not None:
            line += f' "{c["definition"]}"'
        out.append(line)
        first = True
        for name in sorted(c['props']):
            kind, val = c['props'][name]
            out.append(f'* #{code} ^property[{"0" if first else "+"}].code = #{name}')
            out.append(f'* #{code} ^property[=].value{kind} = {val}')
            first = False
    path.write_text('\n'.join(out) + '\n', encoding='utf-8')

def norm(s):
    return re.sub(r'\s+', ' ', (s or '').replace('\n', ' ')).strip()

def norm_code(s):
    # A facility code never contains white space. The register has five codes with a stray
    # space or line break in or around them (for example '31-\n16010011D'); remove it.
    return re.sub(r'\s+', '', s or '')

# A register code is two digits, a hyphen and eight digits, with a trailing D for a dental
# clinic housed in another facility. A row whose code has any other shape is not added.
CODE_SHAPE = re.compile(r'\d{2}-\d{8}D?')

# Register codes that are the permanent code of a facility MY Core carried under a
# provisional code. The provisional code is retired and points to the permanent one.
# Evidence: same facility name and same state; the provisional code is not in the register.
PERMANENT_FOR_PROVISIONAL = {
    '11-10010023': 'PROV-000002',   # Pusat Kawalan Kusta Negara (issue #37)
    '21-01021182': 'PROV-000023',   # Klinik Kesihatan Taman Cendana (found in the 2.2 duplicate check)
}

# Added, because the register lists them, but each has the same name and state as a code
# MY Core already carries that the register does not list. Needs a ruling from the register owner.
POSSIBLE_DUPLICATE = {
    '21-10010288': '21-10060288',   # Klinik Komuniti Bandar Tasik Puteri
}

# Register rows that are not added, with the reason.
NOT_ADDED = ROOT / 'mappings/facility-register-rows-not-added.csv'

def slug(s):
    s = norm(s).lower()
    s = s.replace('(kkia)', '').replace('(standalone)', 'standalone').replace('(pusat pergigian sekolah)', '')
    return re.sub(r'[^a-z0-9]+', '-', s).strip('-')

def title(s):
    small = {'dan', 'di'}
    keep = {'ILKKM', 'RTC', 'UTC', 'KKIA', 'MENTARI'}
    words = []
    for w in norm(s).split(' '):
        core = w.strip('()')
        if core in keep:
            words.append(w)
        elif core.lower() in small:
            words.append(w.lower())
        else:
            words.append(w.capitalize() if not w.startswith('(') else '(' + w[1:].capitalize())
    return ' '.join(words)

LETTERS = 'BCDFGHJKMNPQRSTVWXYZ'            # 20 consonants: no vowels, no L
SYMBOLS = '0123456789' + LETTERS             # 30 symbols
def prefix_candidate(code, attempt):
    seed = f'my-core-accession-prefix:{code}' + (f':{attempt}' if attempt else '')
    n = int.from_bytes(hashlib.sha256(seed.encode('utf-8')).digest()[:8], 'big')
    out = LETTERS[n % 20]; n //= 20
    for _ in range(3):
        out += SYMBOLS[n % 30]; n //= 30
    return out

STATE = {'JOHOR': '01', 'KEDAH': '02', 'KELANTAN': '03', 'MELAKA': '04', 'NEGERI SEMBILAN': '05', 'PAHANG': '06',
         'PULAU PINANG': '07', 'PERAK': '08', 'PERLIS': '09', 'SELANGOR': '10', 'TERENGGANU': '11', 'SABAH': '12',
         'SARAWAK': '13', 'WILAYAH PERSEKUTUAN KUALA LUMPUR': '14', 'WILAYAH PERSEKUTUAN LABUAN': '15',
         'WILAYAH PERSEKUTUAN PUTRAJAYA': '16'}
COMBINED = 'WILAYAH PERSEKUTUAN KUALA LUMPUR DAN PUTRAJAYA'
# Labels already resolved in docs/facility-terminology-provenance.md ("District resolution").
DOC_MAP = {'CHERAS': '1401', 'GELANG PATAH': '0102', 'HULU LANGAT': '1008', 'HULU PERAK': '0808', 'HULU SELANGOR': '1009',
           'KANGAR': '0901', 'KEPONG': '1401', 'LABUAN': '1501', 'LARUT MATANG DAN SELAMA': '0806', 'LEDANG': '0122',
           'LEMBAH PANTAI': '1401', 'PUTRAJAYA': '1601', 'TITIWANGSA': '1401'}
PROPOSED_NOT_ASSIGNED = {'BAGAN DATUK', 'BELURU'}   # 0812 and 1339 are proposed by MOH, not assigned by JPN
EXISTING_TYPE = {'HOSPITAL NEGERI': 'state-hospital', 'HOSPITAL PAKAR MAJOR': 'hospital-major-specialist',
                 'HOSPITAL PAKAR MINOR': 'hospital-minor-specialist', 'HOSPITAL TANPA PAKAR': 'hospital-non-specialist',
                 'INSTITUSI PERUBATAN KHAS': 'special-medical-institution', 'KLINIK DESA': 'klinik-desa',
                 'KLINIK KESIHATAN': 'klinik-kesihatan', 'KLINIK KESIHATAN IBU DAN ANAK': 'klinik-kesihatan-ibu-anak',
                 'KLINIK KOMUNITI': 'klinik-komuniti'}

def main():
    fac_path, type_path = TX / 'CodeSystem-facility-my-core.fsh', TX / 'CodeSystem-facility-type-my-core.fsh'
    fh, fac = read_cs(fac_path)
    th, types = read_cs(type_path)
    _, dist = read_cs(TX / 'CodeSystem-district-my-core.fsh')
    rows = list(csv.DictReader(open(REGISTER, encoding='utf-8-sig', newline='')))
    reg = {norm_code(r['KOD_FASILITI']): r for r in rows}

    by_state_display = collections.defaultdict(dict); per_state = collections.defaultdict(list)
    for code, d in dist.items():
        st = d['props'].get('stateCode', ('', ''))[1].lstrip('#')
        by_state_display[st][norm(d['display']).upper()] = code; per_state[st].append(code)
    # label -> district codes already used by facilities that are in both the register and the code system
    seen = collections.defaultdict(collections.Counter)
    for code, r in reg.items():
        if code in fac and 'district' in fac[code]['props']:
            st = fac[code]['props']['state'][1].lstrip('#')
            seen[(st, norm(r['DAERAH']).upper())][fac[code]['props']['district'][1].lstrip('#')] += 1

    def resolve_state(r):
        label = norm(r['NEGERI']).upper()
        if label in STATE: return STATE[label], 'register state label'
        if label == COMBINED:
            d = norm(r['DAERAH']).upper()
            if d == 'PUTRAJAYA' or norm(r['POSKOD']).startswith('62'): return '16', 'combined KL/Putrajaya label; Putrajaya by district label or postcode 62xxx'
            return '14', 'combined KL/Putrajaya label; Kuala Lumpur by district label or postcode'
        raise SystemExit(f'Unknown state label {label!r}')

    def resolve_district(st, r):
        label = norm(r['DAERAH']).upper()
        if label in PROPOSED_NOT_ASSIGNED: return '', 'left absent: district code proposed by MOH, not assigned by JPN'
        used = seen.get((st, label))
        if used and len(used) == 1: return next(iter(used)), 'same register label as existing facilities, one district code'
        if used and len(used) > 1: return '', 'left absent: register label maps to more than one district code among existing facilities'
        if label in by_state_display[st]: return by_state_display[st][label], 'register label equals district display'
        if label in DOC_MAP and DOC_MAP[label][:2] == st: return DOC_MAP[label], 'label resolved in the 2.1 district resolution table'
        if len(per_state[st]) == 1: return per_state[st][0], 'state has a single district'
        return '', 'left absent: register label not resolved to a district code'

    audit, new_types, not_added = [], collections.OrderedDict(), []
    added = 0
    for code in sorted(reg):
        if code in fac: continue
        r = reg[code]
        if not CODE_SHAPE.fullmatch(code):
            not_added.append({'register_code': code, 'register_name': norm(r['NAMA']), 'register_state': norm(r['NEGERI']), 'register_district': norm(r['DAERAH']),
                              'register_type': norm(r['JENIS_FASILITI']), 'reason': 'code is not two digits, a hyphen and eight digits (optionally followed by D)'})
            continue
        st, st_how = resolve_state(r)
        prov = PERMANENT_FOR_PROVISIONAL.get(code)
        if prov and prov in fac:      # same facility as the provisional code
            dcode = fac[prov]['props'].get('district', ('', ''))[1].lstrip('#'); d_how = f'carried over from {prov} (same facility)'
        else:
            dcode, d_how = resolve_district(st, r)
        jenis = norm(r['JENIS_FASILITI']).upper()
        tcode = EXISTING_TYPE.get(jenis)
        if not tcode:
            tcode = slug(jenis)
            new_types.setdefault(tcode, (title(jenis), norm(r['KATEGORI_FASILITI']).upper()))
        props = collections.OrderedDict()
        props['conceptStatus'] = ('Code', '#active')
        if dcode: props['district'] = ('Code', f'#{dcode}')
        props['facilityType'] = ('Code', f'#{tcode}')
        props['operationalStatus'] = ('Code', '#Operational')
        props['state'] = ('Code', f'#{st}')
        fac[code] = {'display': esc(norm(r['NAMA'])), 'definition': None, 'props': props}
        added += 1
        audit.append({'code': code, 'display': norm(r['NAMA']), 'register_subsector': norm(r['SUBSEKTOR']), 'register_category': norm(r['KATEGORI_FASILITI']),
                      'register_type': norm(r['JENIS_FASILITI']), 'facility_type': tcode, 'register_state': norm(r['NEGERI']), 'state': st, 'state_method': st_how,
                      'register_district': norm(r['DAERAH']), 'district': dcode, 'district_method': d_how,
                      'note': (f'permanent code for {prov}, which is retired' if prov else
                               f'possible duplicate of {POSSIBLE_DUPLICATE[code]}: same name and state, and that code is not in the register' if code in POSSIBLE_DUPLICATE else '')})

    for permanent, prov in PERMANENT_FOR_PROVISIONAL.items():
        if prov in fac and permanent in fac:
            p = fac[prov]['props']
            p['conceptStatus'] = ('Code', '#retired'); p['inactive'] = ('Boolean', 'true'); p['replacedBy'] = ('Code', f'#{permanent}')

    for tcode, (display, category) in new_types.items():
        if tcode not in types:
            types[tcode] = {'display': esc(display), 'definition': esc(f'Facility type "{display}" as recorded in the MOH public facility register (register category: {category.title()}).'), 'props': collections.OrderedDict()}

    used_prefix = {}
    for code in sorted(fac):
        existing = fac[code]['props'].get('accessionPrefix')
        if existing: used_prefix[existing[1].strip('"')] = code
    for code in sorted(fac):
        if 'accessionPrefix' in fac[code]['props']: continue
        attempt = 0
        while True:
            cand = prefix_candidate(code, attempt)
            if cand not in used_prefix: break
            attempt += 1
        used_prefix[cand] = code
        fac[code]['props']['accessionPrefix'] = ('String', f'"{cand}"')

    def patch_header(header, replace=(), add_props=()):
        out = []
        for line in header:
            if line.startswith('* ^version = '): line = f'* ^version = "{VERSION}"'
            for a, b in replace:
                if line.startswith(a): line = b
            out.append(line)
        text = '\n'.join(out)
        for pcode, pdesc, ptype in add_props:
            if f'.code = #{pcode}\n' in text + '\n': continue
            idx = max(i for i, l in enumerate(out) if l.startswith('* ^property['))
            out[idx + 1:idx + 1] = [f'* ^property[+].code = #{pcode}', f'* ^property[=].description = "{pdesc}"', f'* ^property[=].type = #{ptype}']
        return out

    fac_desc = ('Description: "NATIONAL. MOH-maintained healthcare facility register. Codes are opaque identifiers. State, district and facility type are explicit '
                'concept properties and are NEVER derived from digits embedded in the code — hospitals and clinics use different district numbering inside the same '
                'code format, so derivation produces silently wrong geography. operationalStatus describes the real facility; conceptStatus describes the code\'s '
                'lifecycle. The two are deliberately independent. From 2.2 the list also carries every facility in the MOH public facility register as registered on '
                '31 December 2025 (dental clinics, health offices, laboratories, teaching and armed forces hospitals and others); their display is the register name '
                'verbatim. The district property is absent where the district code is proposed by MOH and not yet assigned by JPN (Bagan Datuk, Beluru) or where the '
                'register label does not resolve to exactly one district code. accessionPrefix is the facility\'s 4-character radiology accession number prefix: '
                'it is assigned once, never changed and never reused, and is looked up, not derived."')
    fh = patch_header(fh, replace=[('Description: ', fac_desc)], add_props=[
        ('accessionPrefix', 'Four-character prefix for radiology accession numbers issued by this facility (DICOM Data Standard). Upper-case consonants and digits, first character a letter. Unique across the code system, never changed, never reused.', 'string'),
        ('replacedBy', 'The facility code that replaces this retired code.', 'code')])
    type_desc = None
    for l in th:
        if l.startswith('Description: '): type_desc = l
    th = patch_header(th)
    write_cs(fac_path, fh, fac)
    write_cs(type_path, th, types)

    AUDIT.parent.mkdir(exist_ok=True)
    if audit:
        with open(AUDIT, 'w', newline='', encoding='utf-8') as fhn:
            w = csv.DictWriter(fhn, fieldnames=list(audit[0].keys())); w.writeheader(); w.writerows(audit)
    if not_added:
        with open(NOT_ADDED, 'w', newline='', encoding='utf-8') as fhn:
            w = csv.DictWriter(fhn, fieldnames=list(not_added[0].keys())); w.writeheader(); w.writerows(not_added)
        print(f'register rows not added: {len(not_added)} (see {NOT_ADDED.relative_to(ROOT)})')
    status = collections.Counter(c['props']['conceptStatus'][1] for c in fac.values())
    print(f'facility-my-core: {len(fac)} codes ({added} added this run); conceptStatus {dict(status)}')
    print(f'facility-type-my-core: {len(types)} types; new this run: {len([t for t in new_types])}')
    print(f'district assigned to {sum(1 for a in audit if a["district"])} of {len(audit)} added facilities')
    print(f'accession prefixes: {len(used_prefix)} unique')

if __name__ == '__main__':
    main()
