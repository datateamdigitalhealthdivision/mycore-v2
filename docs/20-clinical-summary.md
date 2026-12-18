# Clinical Summary

New in 2.2. Until 2.1.1 this guide had one document, the ADT note, built on the PERDS2015 discharge fields. From 2.2 there is still one document, the **[MY Core Clinical Summary](StructureDefinition-composition-adt-my-core.html)**, and it covers every kind of summary. Its sections are the sixteen sections of the HL7 International Patient Summary (IPS 2.0.1) plus the four hospital-stay sections the ADT note already had.

The profile keeps its identifier, `composition-adt-my-core`, and its canonical URL. Nothing a vendor built against is renamed.

## One document, several kinds

`Composition.type` says which kind of summary the document is. `Composition.title` says the same in words.

| Kind of summary | `Composition.type` (LOINC) | Tied to an encounter? |
|---|---|---|
| Discharge summary | `18842-5` Discharge summary | Yes |
| Transfer summary | `18761-7` Transfer summary note | Yes |
| Admission note | `47039-3` Hospital Admission history and physical note | Yes |
| Encounter summary, for an outpatient or other visit | `67781-5` Summarization of encounter note | Yes |
| Emergency department discharge | `59258-4` Emergency department Discharge summary | Yes |
| Summary of an episode of care | `34133-9` Summary of episode note | Yes |
| Patient summary | `60591-5` Patient summary Document | No |

The codes are published as the value set [`summary-document-type-my-core`](ValueSet-summary-document-type-my-core.html). The binding is extensible: use one of these codes when it fits.

Every summary names its encounter, except a patient summary, which describes the patient and not one visit.

## The sections

| Section | LOINC | In the IPS | Rule in MY Core | Entries |
|---|---|---|---|---|
| Problem list | `11450-4` | Required | **Compulsory** | [Condition](StructureDefinition-condition-my-core.html) |
| Allergies and intolerances | `48765-2` | Required | **Compulsory** | [AllergyIntolerance](StructureDefinition-allergyintolerance-my-core.html) |
| Medication summary | `10160-0` | Required | **Compulsory** | [Medication Statement](StructureDefinition-medicationstatement-my-core.html), [Prescription](StructureDefinition-medicationrequest-my-core.html) |
| Immunisations | `11369-6` | Recommended | Optional | [Vaccination](StructureDefinition-immunization-my-core.html) |
| Results | `30954-2` | Recommended | Optional | [Laboratory Result](StructureDefinition-observation-lab-my-core.html), [Laboratory Report](StructureDefinition-diagnosticreport-lab-my-core.html), [Radiology Report](StructureDefinition-diagnosticreport-imaging-my-core.html) |
| History of procedures | `47519-4` | Recommended | Optional | [Procedure](StructureDefinition-procedure-my-core.html) |
| Medical devices | `46264-8` | Recommended | Optional | `DeviceUseStatement` |
| Advance directives | `42348-3` | Optional | Optional | `Consent` |
| Alerts | `104605-1` | Optional | Optional | `Flag` |
| Functional status | `47420-5` | Optional | Optional | Condition, `ClinicalImpression` |
| History of past illness | `11348-0` | Optional | Optional | Condition |
| History of pregnancy | `10162-6` | Optional | Optional | `Observation` |
| Patient story | `81338-6` | Optional | Optional | Narrative |
| Plan of care | `18776-5` | Optional | Optional | `CarePlan`, `ServiceRequest`, `Appointment`, `ImmunizationRecommendation` |
| Social history | `29762-2` | Optional | Optional | `Observation` |
| Vital signs | `8716-3` | Optional | Optional | [Vital Sign](StructureDefinition-observation-vitals-my-core.html) |
| Admission diagnosis | `46241-6` | Not in the IPS | Optional | Condition |
| Hospital course | `8648-8` | Not in the IPS | Optional | Narrative |
| Discharge studies summary | `11493-4` | Not in the IPS | Optional | Laboratory Result, Laboratory Report, Radiology Report |
| Discharge diagnosis | `11535-2` | Not in the IPS | Optional | Condition |

Every section may carry narrative text. A section code appears once in a document.

## The three compulsory sections

Problems, allergies and medications are present in every summary. This is the IPS rule, and it exists because a clinician reading a summary must be able to tell "this patient has no known allergies" from "nobody recorded the allergies".

Each of the three carries one of two things:

- **entries**, when the system holds the data; or
- **`emptyReason`**, when it holds none, with text that says so.

A patient with no known allergies:

```json
{
  "title": "Allergies and intolerances",
  "code": { "coding": [ { "system": "http://loinc.org", "code": "48765-2" } ] },
  "text": { "status": "generated", "div": "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>No known allergies.</p></div>" },
  "emptyReason": { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/list-empty-reason", "code": "nilknown" } ] }
}
```

`nilknown` means the patient was asked and there is nothing. `unavailable` means the information could not be obtained. `notasked` means nobody asked. The codes are HL7's list empty reasons.

## What changes for a system built on 2.1.1

| In 2.1.1 | In 2.2 | What to do |
|---|---|---|
| No section was compulsory | Problems, allergies and medications are compulsory | Add the three sections. Where the system holds no data, send `emptyReason` |
| Eleven section codes | Twenty | Nothing, unless the system holds the new data. The eleven are unchanged |
| `encounter` was mandatory | Mandatory except on a patient summary | Nothing |
| `type` bound to all LOINC document types | Bound to the seven kinds above, extensible | Nothing for a discharge summary: `18842-5` is still its code |
| Section entries could be any resource | Entries are the resource types in the table above | Check that coded entries use the profiles listed |

A 2.1.1 discharge summary that already carries problems, allergies and medications is valid in 2.2 without change.

## Relation to the IPS

The Clinical Summary uses the IPS section structure and section codes. It is not itself an IPS document: its entries are MY Core profiles, which code diagnoses with ICD-11 and medicines with the Malaysian Drug Code, where the IPS profiles prefer SNOMED CT. A patient summary on this profile (`60591-5`) carries the same content as an IPS and can be converted to one.

IPS codes are copied into MY Core value sets. The IPS package is not a dependency of the clinical summary.

## Relation to PERDS2015

All twenty-one PERDS2015 discharge fields still map into this structure, with no local extensions beyond ethnicity, religion and district.

## Example

[Example - Discharge summary](Composition-ExampleDischargeNote.html), carried in [Example - ADT discharge document](Bundle-ExampleAdtDocument.html). It shows the three compulsory sections, one of them empty with a reason, an immunisation section and three hospital-stay sections.
