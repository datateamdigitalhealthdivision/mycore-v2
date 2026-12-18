### What version 2.1 covers

MY Core v2.0 published 64 profiles and 121 code systems across the whole of Malaysian healthcare. Version 2.1 focuses the guide on three use cases and publishes the terminology those use cases bind to.

| Use case | What is exchanged | Point integration |
|---|---|---|
| **ADT** | Admission, transfer and discharge notes, carried as FHIR documents | EMR to the national repository |
| **Laboratory** | Reports and their constituent results | EMR to LIS, and results onward |
| **Radiology** | Reports and imaging study metadata | EMR to RIS and PACS |

### Design posture

The guide profiles base FHIR R4 only where a Malaysian constraint exists. Where an international standard covers the requirement, v2.1 adopts it:

- `Encounter.class` binds to HL7 v3 ActCode. `encounter-class-my-core` is retired.
- `Location.type` binds to v3 ServiceDeliveryLocationRoleType, as the 2016 MyHIX discharge summary profile already did.
- `DiagnosticReport.category` binds to HL7 v2 table 0074. `lab-sub-group-my-core` restated it almost one for one and is retired.
- `ImagingStudy.modality` binds to the DICOM code system. `imaging-modality-my-core` is retired.
- Radiology procedures bind to the LOINC/RSNA Radiology Playbook, and body site binds to RadLex anatomy.
- Missing data uses the FHIR data-absent-reason pattern in place of local "unknown" codes.

Local code systems are retained where the code is a persistent operational key that Malaysian systems already store: facility category, district, ethnicity, religion, ward class and specialty, honorifics, the pathology catalogue, and the national imaging procedure list. Roughly 440 concepts, against 24,428 in v2.0.

### The ADT note is a document

The ADT use case is built as a discharge summary in clinical document form, which is easier to implement and easier to demonstrate to a clinical audience than an encounter state machine. The section codes are standard LOINC throughout. All 21 PERDS2015 fields map with no local extensions beyond ethnicity, religion and district: the same national data set, in a modern wire format.

### Laboratory terminology is already published

The Malaysian Pathology Catalogue ships with this guide: 2,934 orderable tests, 291 panels, 1,398 interim local codes, and a ConceptMap covering 1,537 orderables to LOINC. Vendors send the national code, and LOINC alongside it where a mapping is published. Storing LOINC natively is not required.

### What version 2.2 adds

The three use cases are unchanged. Version 2.2 adds content around them:

| Addition | Page |
|---|---|
| The ADT note becomes the Clinical Summary: one document for every kind of summary, with all sections of the International Patient Summary | [Clinical Summary](clinical-summary.html) |
| The drug and the prescription | [Medication](medication.html) |
| Vaccination records, and a record that can back a WHO international certificate | [Vaccination and ICVP](vaccination-and-icvp.html) |
| How image headers are written, including the accession number | [DICOM Data Standard](dicom-data-standard.html) |
| Consent, the personal health record role and the patient summary. PROVISIONAL | [Consent and Patient Access](consent-and-patient-access.html) |

A consent check sits at the same point in all three use cases: before the sending system sends, and before the national repository releases content to another party. The steps are set out in [Consent and Patient Access](consent-and-patient-access.html#the-consent-step). In 2.2 no message format changes because of it.

### What is out of scope

Microbiology and histopathology profiles, structured radiology reporting, and the conformance test suite. RSNA report templates and RadElement common data elements are carried in the annexes as input to a later release.

### Status

Version 2.2.0 is published for vendor and provider review ahead of national adoption. Profiles carry Must Support where the MySejahtera API Gateway specification or PERDS2015 shows the element is populated in Malaysian systems today. Bindings tighten in later releases; the guide will not relax one after vendors have built against it.

Judgements made while authoring this release are recorded in `mappings/v2.1-decision-register.csv` with their basis and a confidence marker. That register is the agenda for the profile-by-profile review.
