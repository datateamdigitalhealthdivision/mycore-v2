#!/usr/bin/env python3
"""Build mappings/hospital-order-catalogue-merge.csv from the consolidated hospital order catalogues.

Input : catalog_all.csv (one row per hospital catalogue item; produced from the AH Orderable workbooks)
Output: the merge sheet. One row per hospital item, carrying the national concept it was merged into.

Merge rule (deliberately conservative): two items become one national concept only when their descriptions
are identical after upper-casing and removing everything that is not a letter or a digit. Anything looser
(spelling variants, word order) is NOT merged; the closest other concept is listed in possible_duplicate_of
for a human to decide.
"""
import csv, re, sys, collections, difflib
SRC, OUT = sys.argv[1], sys.argv[2]
CATS = collections.OrderedDict([
    ('Dietary', ('DIET', 'diet-order-my-core')),
    ('Patient Care', ('PCARE', 'patient-care-order-my-core')),
    ('Monitoring', ('MONIT', 'monitoring-order-my-core')),
    ('Departmental Diagnostic', ('DDIAG', 'departmental-diagnostic-order-my-core')),
    ('Miscellaneous', ('MISC', 'miscellaneous-order-my-core')),
])
ws = lambda s: re.sub(r'\s+', ' ', s).strip()
key = lambda s: re.sub(r'[^A-Z0-9]+', '', s.upper())
rows = [r for r in csv.DictReader(open(SRC, encoding='utf-8')) if r['CATEGORY'] in CATS]
out = []
for cat, (prefix, cs_id) in CATS.items():
    items = [r for r in rows if r['CATEGORY'] == cat]
    groups = collections.OrderedDict()
    for r in items:
        groups.setdefault(key(r['LONG_DESC']), []).append(r)
    def display(members):
        c = collections.Counter(ws(m['LONG_DESC']) for m in members)
        top = max(c.values())
        return sorted([d for d, n in c.items() if n == top], key=lambda d: (-len(d), d))[0]
    concepts = sorted(((display(m), k, m) for k, m in groups.items()), key=lambda t: (t[0].upper(), t[1]))
    coded = [(f'{prefix}-{i:04d}', d, k, m) for i, (d, k, m) in enumerate(concepts, start=1)]
    names = [(c, d.upper()) for c, d, _, _ in coded]
    for code, disp, k, members in coded:
        best, score = '', 0.0
        for oc, od in names:
            if oc == code: continue
            if abs(len(od) - len(disp)) > 6: continue
            s = difflib.SequenceMatcher(None, disp.upper(), od).ratio()
            if s > score: best, score = oc, s
        dup = best if score >= 0.90 else ''
        hospitals = sorted({m['HOSPITAL'] for m in members})
        for m in sorted(members, key=lambda m: (m['HOSPITAL'], m['CODE'])):
            out.append({'category': cat, 'code_system': cs_id, 'national_code': code, 'national_display': disp,
                        'hospitals_reporting': ' '.join(hospitals), 'possible_duplicate_of': dup,
                        'hospital': m['HOSPITAL'], 'hospital_code': m['CODE'], 'hospital_description': ws(m['LONG_DESC']),
                        'hospital_order_type': ws(m['ORDER_TYPE_DESC'])})
with open(OUT, 'w', newline='', encoding='utf-8') as fh:
    w = csv.DictWriter(fh, fieldnames=list(out[0].keys())); w.writeheader(); w.writerows(out)
c = collections.OrderedDict()
for r in out:
    c.setdefault(r['category'], [set(), 0, set()]); c[r['category']][0].add(r['national_code']); c[r['category']][1] += 1
    if r['possible_duplicate_of']: c[r['category']][2].add(r['national_code'])
for k, (codes, n, dups) in c.items():
    print(f'{k:26s} hospital items {n:4d} -> national concepts {len(codes):4d} | flagged as possible duplicates {len(dups):3d}')
