# Examples

Three worked chains show what a conformant payload looks like, end to end. They are the fastest route into the guide for anyone evaluating MY Core.

All examples share one patient, one hospital and two clinicians, so the three use cases join up as they would in a deployment.

## Shared context

Used by all three use cases.

| Example | Profile | |
|---|---|---|
| [Hospital Tengku Ampuan Rahimah](Organization-ExampleHospital.html) | [MY Core Organization](StructureDefinition-organization-my-core.html) | the facility, carrying the national facility code |
| [Siti binti Abdullah](Patient-ExamplePatient.html) | [MY Core Patient](StructureDefinition-patient-my-core.html) | MyKad identifier, ethnicity, religion, district |
| [Dr Lim Wei Ming](Practitioner-ExampleDoctor.html) | [MY Core Practitioner](StructureDefinition-practitioner-my-core.html) | admitting physician, MMC registration number |
| [Dr Nurul Huda](Practitioner-ExampleRadiologist.html) | [MY Core Practitioner](StructureDefinition-practitioner-my-core.html) | reporting radiologist |

## ADT and discharge summary

A patient is admitted through the emergency department, moves ward, and is discharged home with a discharge summary issued as a FHIR document.

| Step | Example | Profile |
|---|---|---|
| 1. Admission | [Inpatient admission](Encounter-ExampleAdmission.html) | [MY Core Admitted Encounter](StructureDefinition-encounter-admission-my-core.html) |
| 2. First ward | [Acute Medical Unit](Location-ExampleAdmissionWard.html) | [MY Core Location](StructureDefinition-location-my-core.html) |
| 3. Transfer | [Medical Ward 3B](Location-ExampleWard.html) | [MY Core Location](StructureDefinition-location-my-core.html) |
| 4. The diagnosis | [Pneumonia](Condition-ExamplePneumonia.html) | [MY Core Condition](StructureDefinition-condition-my-core.html) |
| 5. The summary | [Discharge summary](Composition-ExampleDischargeNote.html) | [MY Core Clinical Summary](StructureDefinition-composition-adt-my-core.html) |
| 6. The document | [ADT discharge document](Bundle-ExampleAdtDocument.html) | [MY Core Document Bundle](StructureDefinition-bundle-document-my-core.html) |

**What to look at.** The transfer in step 3 is the part vendors most often get wrong. The first `Encounter.location` entry has its `period.end` closed and `status` set to `completed`, and a new entry opens with `status = active`. The existing entry is never overwritten. Discharge disposition is drawn from HL7 Terminology plus the two national supplement codes.

## Laboratory

An EMR places a full blood count order on the laboratory information system; the LIS returns a result and a report.

| Step | Example | Profile |
|---|---|---|
| 1. Order | [Full blood count order](ServiceRequest-ExampleLabOrder.html) | [MY Core Laboratory Order](StructureDefinition-servicerequest-lab-my-core.html) |
| 2. Specimen | [EDTA whole blood](Specimen-ExampleSpecimen.html) | [MY Core Specimen](StructureDefinition-specimen-my-core.html) |
| 3. Panel | [Full blood count (panel)](Observation-ExampleFbcPanel.html) | [MY Core Laboratory Result](StructureDefinition-observation-lab-my-core.html) |
| 3a. | [Haemoglobin](Observation-ExampleHaemoglobin.html) · [Haematocrit](Observation-ExampleHaematocrit.html) · [White cells](Observation-ExampleWhiteCells.html) · [Platelets](Observation-ExamplePlatelets.html) | the four analytes the panel groups |
| 4. Report | [Full blood count report](DiagnosticReport-ExampleFbcReport.html) | [MY Core Laboratory Report](StructureDefinition-diagnosticreport-lab-my-core.html) |

**What to look at.** A full blood count is ordered as one thing and resulted as many. The order and the report carry the national panel code `H-P1` with LOINC `58410-2` alongside it. The panel Observation carries no value of its own; the measured analytes hang off `hasMember`.

Compare the four analytes. Each carries a national code and a LOINC code side by side. Haemoglobin (`H-T187`) had no LOINC mapping before 2.2; this release adds `718-7`, marked *wider* because that code does not specify the method. **A missing LOINC mapping is not a conformance failure**: 1,397 orderables still have none, and an analyte that carries its national code alone is conformant.

## Radiology

An EMR places a chest radiograph order; the RIS and PACS publish the study, the retrieval endpoint and the report.

| Step | Example | Profile |
|---|---|---|
| 1. Order | [Chest radiograph order](ServiceRequest-ExampleImagingOrder.html) | [MY Core Imaging Order](StructureDefinition-servicerequest-imaging-my-core.html) |
| 2. Endpoint | [DICOMweb retrieval endpoint](Endpoint-ExamplePacsEndpoint.html) | [MY Core DICOMweb Endpoint](StructureDefinition-endpoint-dicomweb-my-core.html) |
| 3. Study | [Chest radiograph study](ImagingStudy-ExampleChestStudy.html) | [MY Core Imaging Study](StructureDefinition-imagingstudy-my-core.html) |
| 4. Report | [Chest radiograph report](DiagnosticReport-ExampleChestReport.html) | [MY Core Radiology Report](StructureDefinition-diagnosticreport-imaging-my-core.html) |

**What to look at.** Images are never carried in the FHIR payload. `ImagingStudy` publishes metadata and points at an `Endpoint`; the image bytes are retrieved over DICOMweb from PACS. The procedure code is a LOINC/RSNA Radiology Playbook code and the body site is a RadLex concept, the same vocabularies the order and the report use.

## Medication, vaccination and consent

New in 2.2. These hang off the same patient and admission, and the discharge summary above lists them in its sections.

| Example | Profile | |
|---|---|---|
| [Diphenhydramine expectorant (drug)](Medication-ExampleDiphenhydramineExpectorant.html) | [MY Core Medication](StructureDefinition-medication-my-core.html) | a drug coded with the Malaysian Drug Code and WHO ATC |
| [Discharge prescription](MedicationRequest-ExampleDischargePrescription.html) | [MY Core Prescription](StructureDefinition-medicationrequest-my-core.html) | points to the drug; frequency and route from the PhIS lists |
| [Discharge medication without MDC](MedicationStatement-ExampleDischargeAmoxicillin.html) | [MY Core Medication Statement](StructureDefinition-medicationstatement-my-core.html) | what a system that holds no MDC sends: ATC and text |
| [Pneumococcal vaccination](Immunization-ExamplePneumococcalVaccination.html) | [MY Core Vaccination](StructureDefinition-immunization-my-core.html) | an ordinary vaccination. The batch number and manufacturer are placeholders |
| [Consent to share](Consent-ExampleSharingConsent.html) | [MY Core Consent](StructureDefinition-consent-my-core.html) | **PROVISIONAL.** A recorded decision to permit sharing |

**What to look at.** In the discharge summary the three compulsory sections are present. Allergies has no entries and says why, with `emptyReason` set to `nilknown`: the patient was asked and has none.

## Using these

Every example downloads as JSON or XML from its own page, and all of them are inside [`package.tgz`](package.tgz) and [`definitions.json.zip`](definitions.json.zip). They validate against the profiles in this guide. Where a payload fails and an example passes, compare the two before raising an issue.
