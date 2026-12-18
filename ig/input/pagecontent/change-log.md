# Change Log

## 2.2.0 (current)

Version 2.2 keeps the three use cases of 2.1 and adds content around them: a clinical summary with every section of the International Patient Summary, medication and vaccination profiles, a DICOM data standard, a larger facility list, and terminology downloads as CSV and Parquet.

### Scope of 2.2

| | 2.1.1 | 2.2.0 |
|---|---|---|
| Resource profiles | 30 | 35 |
| Code systems | 39 | 49 |
| Concepts in those code systems | 10,276 | 14,462 |
| Value sets | 333 | 343 |
| Concept maps | 6 | 11 |
| Naming systems | 5 | 10 |
| Actors | 6 | 8 |
| Worked examples | 21 | 27 |

Both columns are counted the same way, from the build output. Some 2.1.1 figures differ slightly from the figures the 2.1.1 pages quoted, which were counted differently.

### What a system built on 2.1.1 must change

| Change | Who is affected | What to do |
|---|---|---|
| The clinical summary must carry problems, allergies and medications | Every system that sends a discharge summary | Add the three sections. Where there is no data, send `emptyReason` |
| Coded entries in a summary section must be of the resource types the section allows | Systems that put other resource types in a section | Check against the table in [Clinical Summary](clinical-summary.html) |
| An accession number longer than 16 characters is an error | RIS and EMR vendors | Shorten to the national format. Numbers already issued are not rewritten |
| Fasting glucose `C-T121` maps to LOINC `14771-0`, not `60017-1` | Laboratory systems using the published map | Reload the map |

Everything else in 2.2 is additive.

### Clinical summary

- **One document for every kind of summary.** The MY Core ADT Note becomes the [MY Core Clinical Summary](StructureDefinition-composition-adt-my-core.html). Its identifier and canonical URL are unchanged. `Composition.type` says which kind it is: discharge summary, transfer summary, admission note, encounter summary, emergency department discharge, episode summary or patient summary.
- **Twenty sections**, up from eleven: the sixteen sections of the International Patient Summary 2.0.1 and the four hospital-stay sections.
- **Problems, allergies and medications are compulsory**, each with entries or a stated reason for being empty.
- **`encounter` is compulsory except on a patient summary.**

### Medication

- New [MY Core Medication](StructureDefinition-medication-my-core.html) and [MY Core Prescription](StructureDefinition-medicationrequest-my-core.html).
- **Malaysian Drug Code** named as a code system in the hyphenated layout of the MOH Drug Formulary. The codes are not published; they are available on request.
- PhIS frequency, route and unit lists and the dose-form list republished from the v2.0 line, marked PROVISIONAL.

### Vaccination and ICVP

- New [MY Core Vaccination](StructureDefinition-immunization-my-core.html) for any vaccination.
- New [MY Core ICVP Vaccination](StructureDefinition-immunization-icvp-my-core.html), built directly on WHO's draft ICVP profile and marked PROVISIONAL. The guide now depends on the WHO package `smart.who.int.icvp` 0.2.0.

### Consent and patient access

All PROVISIONAL. A [MY Core Consent](StructureDefinition-consent-my-core.html) profile, a Personal Health Record actor, the patient summary as a kind of clinical summary, and a consent step described for the three use cases. No policy is set. See [Consent and Patient Access](consent-and-patient-access.html).

### DICOM Data Standard

New page, PROVISIONAL, with three compulsory rules. See [DICOM Data Standard](dicom-data-standard.html).

- **Accession number**: the facility's four-character accession prefix and a 12-digit counter. The earlier pattern of facility code, date and sequence could not fit DICOM's 16 characters.
- **Patient ID** is the hospital medical record number, sent with its issuer. **Patient name** is the full name, unsplit.
- Every facility now carries an `accessionPrefix`.

### Terminology in 2.2

- **Facility list.** 5,470 facilities, up from 3,370: 2,100 facilities from the MOH public register that the list did not carry are added, mostly dental clinics and health offices. Facility types go from 11 to 42.
- **Two provisional codes retired**, each pointing to its permanent code: `PROV-000002` to `11-10010023`, and `PROV-000023` to `21-01021182`.
- **Active facilities value set** now filters on `conceptStatus`, which every code carries. The earlier filter returned nothing on some servers.
- **Naming systems.** The five published naming systems now state the identifier addresses the profiles use, with the earlier `/sid/` addresses kept as non-preferred. Five are added: newborn, foreign worker, order, accession number and document.
- **Pathology catalogue.** Fasting glucose corrected to LOINC `14771-0`. Haemoglobin `H-T187` given LOINC `718-7` as a wider match while its LOINC request is pending. Two panel names corrected. The mappings for HbA1c and urea are unchanged and with the pathology team for review.
- **Hospital order lists.** Five PROVISIONAL national lists for dietary, patient care, monitoring, departmental diagnostic and miscellaneous orders, merged from three hospitals' catalogues, each with a map from the hospital's own code. Not bound to any profile.
- **On request.** SNOMED CT, ICD-11 and the Malaysian Drug Code are stated as available on request from <datadigitalph@moh.gov.my>.

### Downloads

Every code system, concept map and enumerable value set downloads as JSON, XML, CSV and Parquet, one at a time or as a package. See [Downloads](downloads.html).

### Capability statements

- Every actor now lists the search parameters it must support.
- The order placer states its route: a transaction Bundle to the national repository.
- Two actors added: Vaccination Record Source and Personal Health Record.

### Examples

- The admission example closes its first location when the patient moves ward.
- The discharge summary example carries the compulsory sections.
- New examples for a drug, a prescription, a medication statement without MDC, a diagnosis, a vaccination and a consent.
- The radiology example uses an accession number in the national format.

### Issues addressed

| Issue | Outcome |
|---|---|
| #41 Accession pattern cannot fit DICOM | Replaced by the national format in the DICOM Data Standard |
| #39 Pathology catalogue faults | Two faults and two typos corrected. HbA1c and urea referred to the pathology team |
| #38 Facility identifier has two addresses | Naming systems aligned with the profiles |
| #37 `PROV-000002` duplicates a permanent code | Retired, with a pointer to `11-10010023`. `PROV-000023` is the same case and is treated the same way |
| #36 Facility list smaller than the MOH register | 2,100 facilities added. One register row has a malformed code and is not added |
| #29 Active facilities value set returns nothing | Filter corrected, as proposed in pull request #30 |
| #24 to #27 Consent, consent step, patient summary, PHR role | Building blocks added, PROVISIONAL |

## 2.1.0

Version 2.1 focuses the guide on three use cases: **ADT and discharge summary, laboratory reports, radiology reports**. It publishes the national terminology those use cases bind to.

Content outside those three use cases remains in the repository and returns to the published guide by configuration when a later use case needs it.

### Scope

| | 2.0 | 2.1 |
|---|---|---|
| Resource profiles | 64 | 30 |
| Observation profiles | 24 | 2 (laboratory result, vital signs) |
| Concept maps | 0 | 7 |

Profiles are grouped into a shared spine and one group per use case, so a vendor building a single integration reads the spine and one group.

Observation is now two profiles. Anything that differs only by the value in `code`, such as fasting against random glucose or systolic against diastolic blood pressure, is a value set entry rather than a separate profile, and blood pressure keeps the standard two-component shape that consuming systems expect.

### Identity

- **Patient identifiers.** MyKad, MyKid, MyTentera and MyPolis are one JPN identifier sharing one namespace. Passport uses the HL7 per-country namespace. Every slice is typed against HL7 v2 table 0203 and discriminates on both system and type.
- **Identifier namespaces** are consolidated to a single scheme, `https://id.kkmhub.moh.gov.my/{domain}/{identifier}`.
- **Citizenship** bound to ISO 3166-1 alpha-2, which enumerates all 249 codes and validates offline.
- **Religion** carried on the HL7 `patient-religion` extension with MOH codes, and a published concept map to HL7 v3-ReligiousAffiliation.

### Terminology

- **National facility register.** 3,370 facilities and 11 facility types. Retired and provisional facility codes are retained, because the medical record numbers issued under them persist.
- **Concept definitions** supplied by MOH across 20 national code systems.
- **Discharge disposition** bound to HL7 Terminology plus two national supplement codes, `absconded` and `admitted`, with a concept map from the 2.0 list. Leave of absence is carried as `Encounter.status = onleave`, which keeps the encounter open, rather than as a discharge.
- **Discharge summary sections** pinned to the eleven LOINC codes used by the 2016 MyHIX CDA profile.
- **Malaysian Pathology Catalogue.** 2,934 orderable tests, 291 panels, 1,398 interim local codes, with concept maps to LOINC and to the interim codes.

### Radiology moves to international standards

- **Body site** binds to **RadLex** anatomy, 38,178 concepts maintained by RSNA.
- **Procedures** bind to the **LOINC/RSNA Radiology Playbook**: 5,954 codes, published as a full catalogue plus nine modality-scoped pick lists, with RPID translation.
- **Modality** uses **DICOM CID 29**.

The national imaging lists are superseded for new implementations and remain published with concept maps, so systems holding those codes can translate them.

### Documentation

- Navigation restructured into Conformance, Guidance, FHIR Artefacts, Examples and Support.
- New pages: Examples, Capability Statements, Terminology Index, Licence and Legal, Change Log.
- The [Terminology Index](terminology-index.html) lists every standard the guide uses, with download links for all national terminology.

## 2.0.0

Initial national publication: the full artefact library, canonical base lock and the pathology catalogue.
