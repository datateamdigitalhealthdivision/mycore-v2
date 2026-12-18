#!/usr/bin/env python3
"""MY Core 2.2: build the provisional hospital order lists from the merge sheet.

Reads   mappings/hospital-order-catalogue-merge.csv
Writes  ig/input/resources-managed/CodeSystem-<list>.json, ValueSet-<list>.json and
        ConceptMap-<list>-from-hospital-codes.json for each of the five lists.

The merge sheet is the thing to edit. To merge two national concepts, give their rows the same
national_code and national_display; to correct a spelling, change national_display on every row of
that code. Then run this script from the repository root. Idempotent.
"""
import csv, json, pathlib, collections
ROOT = pathlib.Path(__file__).resolve().parents[3]
SHEET = ROOT / 'mappings/hospital-order-catalogue-merge.csv'
OUT = ROOT / 'ig/input/resources-managed'
BASE = 'https://standards.moh.gov.my/fhir/my-core'
PUBLISHER = 'Data Team, Digital Health Division, Ministry of Health Malaysia'
VERSION, DATE = '2.2.0', '2026-12-17'
HOSPITALS = collections.OrderedDict([          # sheet label -> (facility-my-core code, name)
    ('HTA', ('11-06050013', 'Hospital Tengku Ampuan Afzan')),
    ('SDG', ('11-10090018', 'Hospital Sultan Idris Shah (Hospital Serdang)')),
    ('SGB', ('11-10010019', 'Hospital Sungai Buloh')),
])
LISTS = collections.OrderedDict([              # code system id -> (name, title, what it lists)
    ('diet-order-my-core', ('DietOrderMyCore', 'Dietary Orders', 'dietary orders: diets, feeds and nutritional products ordered for a patient')),
    ('patient-care-order-my-core', ('PatientCareOrderMyCore', 'Patient Care Orders', 'patient care orders: nursing and ward care ordered for a patient')),
    ('monitoring-order-my-core', ('MonitoringOrderMyCore', 'Monitoring Orders', 'monitoring orders: observations and charts ordered for a patient')),
    ('departmental-diagnostic-order-my-core', ('DepartmentalDiagnosticOrderMyCore', 'Departmental Diagnostic Orders', 'departmental diagnostic orders: diagnostic tests performed by a clinical department rather than the laboratory or radiology')),
    ('miscellaneous-order-my-core', ('MiscellaneousOrderMyCore', 'Miscellaneous Orders', 'miscellaneous orders: forms, consents and requests carried in the order catalogue')),
])
NOTE = ('PROVISIONAL. Harmonised from the order catalogues of three MOH hospitals ({names}), as exported from their hospital information system and '
        'received on 16 December 2026. Items were merged only when their descriptions were identical apart from case, spacing and punctuation; '
        'spelling is as received. The list has not yet been reviewed by the content team, is not bound by any profile in MY Core 2.2, and its codes may be '
        'merged or withdrawn before it is made final. The source of every code is mappings/hospital-order-catalogue-merge.csv.')

def dump(name, obj):
    (OUT / name).write_text(json.dumps(obj, indent=2, ensure_ascii=False), encoding='utf-8')

def main():
    rows = list(csv.DictReader(open(SHEET, encoding='utf-8')))
    names = ', '.join(n for _, n in HOSPITALS.values())
    for cs_id, (name, title, what) in LISTS.items():
        mine = [r for r in rows if r['code_system'] == cs_id]
        concepts = collections.OrderedDict()
        for r in mine:
            c = concepts.setdefault(r['national_code'], {'display': r['national_display'], 'hospitals': []})
            if c['display'] != r['national_display']:
                raise SystemExit(f'{r["national_code"]} has two displays in the merge sheet: {c["display"]!r} and {r["national_display"]!r}')
            if r['hospital'] not in c['hospitals']: c['hospitals'].append(r['hospital'])
        cs_url, vs_url = f'{BASE}/CodeSystem/{cs_id}', f'{BASE}/ValueSet/{cs_id}'
        desc = f'National list of {what}. ' + NOTE.format(names=names)
        dump(f'CodeSystem-{cs_id}.json', {
            'resourceType': 'CodeSystem', 'id': cs_id, 'url': cs_url, 'version': VERSION, 'name': name, 'title': title + ' (provisional)',
            'status': 'draft', 'experimental': False, 'date': DATE, 'publisher': PUBLISHER, 'description': desc,
            'caseSensitive': True, 'valueSet': vs_url, 'content': 'complete', 'count': len(concepts),
            'property': [{'code': 'reportedBy', 'description': 'Facility code (facility-my-core) of a hospital whose order catalogue carries this item.', 'type': 'code'}],
            'concept': [{'code': code, 'display': c['display'],
                         'property': [{'code': 'reportedBy', 'valueCode': HOSPITALS[h][0]} for h in sorted(c['hospitals'])]}
                        for code, c in sorted(concepts.items())]})
        dump(f'ValueSet-{cs_id}.json', {
            'resourceType': 'ValueSet', 'id': cs_id, 'url': vs_url, 'version': VERSION, 'name': name + 'VS', 'title': title + ' (provisional)',
            'status': 'draft', 'experimental': False, 'date': DATE, 'publisher': PUBLISHER,
            'description': f'All codes of the provisional national list of {what}. ' + NOTE.format(names=names),
            'compose': {'include': [{'system': cs_url}]}})
        groups = []
        for label, (fcode, fname) in HOSPITALS.items():
            els = collections.OrderedDict()
            for r in mine:
                if r['hospital'] != label: continue
                e = els.setdefault(r['hospital_code'], {'code': r['hospital_code'], 'display': r['hospital_description'], 'target': []})
                if not any(t['code'] == r['national_code'] for t in e['target']):
                    e['target'].append({'code': r['national_code'], 'display': r['national_display'], 'equivalence': 'equivalent'})
            if els:
                groups.append({'source': f'https://id.kkmhub.moh.gov.my/order-catalogue/{fcode}', 'target': cs_url,
                               'element': [els[k] for k in sorted(els)]})
        cm_id = cs_id.replace('-my-core', '') + '-hospital-to-my-core'
        dump(f'ConceptMap-{cm_id}.json', {
            'resourceType': 'ConceptMap', 'id': cm_id, 'url': f'{BASE}/ConceptMap/{cm_id}', 'version': VERSION, 'name': name.replace('MyCore', '') + 'HospitalToMyCore',
            'title': title + ' - hospital codes to national codes (provisional)', 'status': 'draft', 'experimental': False, 'date': DATE, 'publisher': PUBLISHER,
            'description': (f'PROVISIONAL. Maps each hospital\'s own order catalogue code to the provisional national code in {cs_id}. One group per hospital. '
                            'The source system of a group is https://id.kkmhub.moh.gov.my/order-catalogue/{facilityCode}, a PROVISIONAL address for that hospital\'s own order catalogue codes; '
                            f'the hospitals are {names}.'),
            'targetCanonical': vs_url, 'group': groups})
        print(f'{cs_id}: {len(concepts)} concepts; map groups {[len(g["element"]) for g in groups]}')

if __name__ == '__main__':
    main()
