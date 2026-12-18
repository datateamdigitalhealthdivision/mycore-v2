#!/usr/bin/env python3
"""MY Core 2.2 one-off: pathology catalogue corrections from GitHub issue #39.

1. C-T121 Fasting Glucose was mapped to LOINC 60017-1 (lactate dehydrogenase in body fluid, an error carried
   over from the source catalogue). Remapped to 14771-0, Fasting glucose [Moles/volume] in Serum or Plasma.
2. H-T187 Hemoglobin had no LOINC mapping (source catalogue: "Pending LOINC Request", interim code H-Temp L275).
   A mapping to 718-7 is added with equivalence "wider" because 718-7 does not specify the method. The interim
   mapping is left in place for the pathology catalogue owners to retire.
3. C-T655 HbA1c and C-T150 Urea are NOT changed. A comment records that they are under pathologist review.
4. Two panel names are spelling-corrected: "Renal Profie" and "JAK2V617F Mutation Anaysis".
Run from the repository root. Idempotent.
"""
import json, pathlib, re
ROOT = pathlib.Path(__file__).resolve().parents[3]
MAN = ROOT / 'ig/input/resources-managed'
TX = ROOT / 'ig/input/fsh/terminology-termx'
REVIEW = {
    'C-T655': 'Under pathologist review (issue #39). The catalogue reports HbA1c in %, while 59261-8 is the IFCC code reported in mmol/mol; 4548-4 is the code reported in %. Mapping unchanged pending the pathology catalogue owners.',
    'C-T150': 'Under pathologist review (issue #39). 14937-7 is urea nitrogen; 22664-7 is urea [Moles/volume] in Serum or Plasma. Mapping unchanged pending the pathology catalogue owners.',
}
def dump(path, obj):
    path.write_text(json.dumps(obj, indent=2, ensure_ascii=False), encoding='utf-8')

cm_path = MAN / 'ConceptMap-pathology-orderable-to-loinc.json'
raw = cm_path.read_text(encoding='utf-8')
cm = json.loads(raw)
group = cm['group'][0]
elements = group['element']
by_code = {e['code']: e for e in elements}
by_code['C-T121']['target'] = [{'code': '14771-0', 'equivalence': 'equivalent',
    'comment': 'Corrected in 2.2 (issue #39). Previously 60017-1, which is lactate dehydrogenase in body fluid.'}]
if 'H-T187' not in by_code:
    new = {'code': 'H-T187', 'display': 'Hemoglobin', 'target': [{'code': '718-7', 'equivalence': 'wider',
        'comment': 'Added in 2.2 (issue #39). 718-7 does not specify a method; the catalogue records automated count and holds interim code H-Temp L275 pending a LOINC request.'}]}
    pos = next((i for i, e in enumerate(elements) if e['display'].casefold() > new['display'].casefold()), len(elements))
    elements.insert(pos, new)        # the file is ordered by display, case-insensitively
for code, text in REVIEW.items():
    for t in by_code[code]['target']:
        t['comment'] = text
n = len(elements)
cm['version'] = '1.1.0'
cm['description'] = (f'Maps the Malaysian Pathology Catalogue to LOINC. {n:,} of the 2,934 orderable tests are covered; mapping of the remainder is in progress. '
                     'Vendors send the national code and, where a mapping exists, the LOINC code alongside it. Two mappings (C-T655 HbA1c, C-T150 Urea) are under pathologist review and carry a comment.')
dump(cm_path, cm)
used = []
for e in elements:
    for t in e['target']:
        if t['code'] not in used: used.append(t['code'])      # value set follows the map order

vs_path = MAN / 'ValueSet-pathology-catalogue-my-core.json'
vs = json.loads(vs_path.read_text(encoding='utf-8'))
for inc in vs['compose']['include']:
    if inc.get('system') == 'http://loinc.org':
        keep = {c['code']: c for c in inc['concept']}
        inc['concept'] = [keep.get(c, {'code': c}) for c in used]
dump(vs_path, vs)

fsh = TX / 'ValueSet-pathology-loinc-my-core.fsh'
lines = fsh.read_text(encoding='utf-8').split('\n')
head = [l for l in lines if not l.startswith('* http://loinc.org#')]
while head and not head[-1].strip(): head.pop()
head = [('* ^version = "2.2.0"' if l.startswith('* ^version = ') else l) for l in head]
numeric = sorted(used, key=lambda c: tuple(int(x) for x in c.split('-')))        # the FSH file is ordered by LOINC number
fsh.write_text('\n'.join(head + [f'* http://loinc.org#{c}' for c in numeric]) + '\n', encoding='utf-8')

for name, pairs in {'CodeSystem-pathology-panel-my-core.fsh': [('Renal Profie', 'Renal Profile'), ('Mutation Anaysis', 'Mutation Analysis')],
                    'ValueSet-pathology-panel-c-p46-my-core.fsh': [('Renal Profie', 'Renal Profile')],
                    'ValueSet-pathology-panel-h-p34-my-core.fsh': [('Mutation Anaysis', 'Mutation Analysis')]}.items():
    p = TX / name
    s = p.read_text(encoding='utf-8'); t = s
    for a, b in pairs: t = t.replace(a, b)
    if t != s:
        t = t.replace('* ^version = "2.1.1"', '* ^version = "2.2.0"')
        p.write_text(t, encoding='utf-8')
print(f'orderable-to-loinc: {n} mapped orderables, {len(used)} distinct LOINC codes')
