# TermX back-port list for 2.2

2.2 was written in the repository first. TermX still holds the 2.1.1 content.

**The TermX sync must stay paused until every item in section 1 is loaded into TermX.** The folder `ig/input/fsh/terminology-termx/` is regenerated from TermX by the `termx-bridge` robot. If the robot runs before TermX is updated, it puts the 2.1.1 version of each file below back, and 2.2 is silently undone for that artefact.

The bridge manifest `.termx-bridge-manifest.json` was not edited.

## 1. TermX-owned artefacts changed in 2.2

Fifteen files in `ig/input/fsh/terminology-termx/`. Load each into TermX at version 2.2.0.

| Artefact | File | What changed |
|---|---|---|
| `facility-my-core` | `CodeSystem-facility-my-core.fsh` | 3,370 to 5,470 codes: 2,100 added from the MOH register. `PROV-000002` and `PROV-000023` retired, each with a new property `replacedBy` naming its permanent code (`11-10010023`, `21-01021182`). New property `accessionPrefix` on every code |
| `facility-type-my-core` | `CodeSystem-facility-type-my-core.fsh` | 11 to 42 types |
| `facility-my-core-active-vs` | `ValueSet-facility-my-core-active-vs.fsh` | Filter replaced: includes codes whose `conceptStatus` is `active` or `experimental` |
| `facility-my-core-vs` | `ValueSet-facility-my-core-vs.fsh` | Version and description |
| `facility-type-my-core-vs` | `ValueSet-facility-type-my-core-vs.fsh` | Version and description |
| `pathology-loinc-my-core` | `ValueSet-pathology-loinc-my-core.fsh` | `60017-1` removed; `14771-0` and `718-7` added |
| `pathology-panel-my-core` | `CodeSystem-pathology-panel-my-core.fsh` | Two display names corrected: "Renal Profile", "JAK2V617F Mutation Analysis" |
| `pathology-panel-c-p46-my-core` | `ValueSet-pathology-panel-c-p46-my-core.fsh` | Title corrected: "Renal Profile" |
| `pathology-panel-h-p34-my-core` | `ValueSet-pathology-panel-h-p34-my-core.fsh` | Title corrected: "Mutation Analysis" |
| `composition-adt-my-core` | `StructureDefinition-composition-adt-my-core.fsh` | Rewritten as the MY Core Clinical Summary: 20 section slices, 3 compulsory, document type value set, `encounter` rule |
| `adt-section-code-my-core` | `ValueSet-adt-section-code-my-core.fsh` | 11 to 20 LOINC section codes; retitled |
| `medicationstatement-my-core` | `StructureDefinition-medicationstatement-my-core.fsh` | `medication[x]` may reference MY Core Medication |
| `servicerequest-imaging-my-core` | `StructureDefinition-servicerequest-imaging-my-core.fsh` | Accession number rules `my-core-accession-1` and `my-core-accession-2` |
| `diagnosticreport-imaging-my-core` | `StructureDefinition-diagnosticreport-imaging-my-core.fsh` | Same accession number rules |
| `imagingstudy-my-core` | `StructureDefinition-imagingstudy-my-core.fsh` | Description of the accession identifier |

## 2. New artefacts written outside the TermX folder

These are not in TermX at all. The robot does not touch them, so they are safe as they are. Load them into TermX when TermX becomes their owner, then move the files.

| Where | Artefacts |
|---|---|
| `ig/input/fsh/v22/10-clinical-summary.fsh` | Value set `summary-document-type-my-core`; invariants `my-core-summary-1`, `my-core-summary-2` |
| `ig/input/fsh/v22/20-medication.fsh` | Code system `malaysian-drug-code` (no content); profiles `medication-my-core`, `medicationrequest-my-core`; invariant `my-core-mdc-1` |
| `ig/input/fsh/v22/30-immunization.fsh` | Profiles `immunization-my-core`, `immunization-icvp-my-core` |
| `ig/input/fsh/v22/40-consent.fsh` | Profile `consent-my-core` |
| `ig/input/fsh/v22/50-dicom.fsh` | Invariants `my-core-accession-1`, `my-core-accession-2` |
| `ig/input/resources-managed/` | Five hospital order lists: a code system, a value set and a concept map each (15 files). Concept map `pathology-orderable-to-loinc` and value set `pathology-catalogue-my-core`, both changed |
| `ig/scripts/migrate-legacy-assets.py` | Ten naming systems; PhIS frequency, route and unit lists and the dose-form list |

## 3. Scripts that regenerate 2.2 content

Each can be run again and gives the same result.

| Script | Regenerates |
|---|---|
| `ig/scripts/v22/add-register-facilities.py` | The facility list, facility types and accession prefixes |
| `ig/scripts/v22/fix-pathology-issue-39.py` | The pathology corrections |
| `ig/scripts/v22/build-hospital-order-lists.py` | The hospital order lists, from `mappings/hospital-order-catalogue-merge.csv` |

## 4. Versions

Artefacts changed in 2.2 carry version 2.2.0. TermX-owned artefacts that did not change still carry 2.1.1 in their own `version` element. The guide as a whole is 2.2.0.
