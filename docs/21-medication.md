# Medication

New in 2.2. Until 2.1.1 this guide had one medication profile, the Medication Statement, with no drug code. 2.2 adds the drug itself and the prescription.

## The three profiles

| Profile | Base resource | What it is | Use it for |
|---|---|---|---|
| [MY Core Medication](StructureDefinition-medication-my-core.html) | `Medication` | The drug: what was prescribed or taken | The coded drug that a prescription or a medication statement points to |
| [MY Core Prescription](StructureDefinition-medicationrequest-my-core.html) | `MedicationRequest` | One drug ordered for one patient | Inpatient orders, outpatient prescriptions and discharge prescriptions |
| [MY Core Medication Statement](StructureDefinition-medicationstatement-my-core.html) | `MedicationStatement` | A drug the patient is on, as reported or recorded | The medication list of a clinical summary when there is no prescription behind an item |

Dispensing by pharmacy and administration on the ward are not profiled in 2.2.

## How the drug is coded

`Medication.code` carries up to three codes and always carries text.

| Code | System | Rule |
|---|---|---|
| Malaysian Drug Code (MDC) | `https://standards.moh.gov.my/fhir/my-core/CodeSystem/malaysian-drug-code` | Sent by every system that holds MDC |
| WHO ATC | `http://www.whocc.no/atc` | Sent alongside where known |
| SNOMED CT | `http://snomed.info/sct` | Optional, where the sender is licensed and holds it |
| Text | `code.text` | **Compulsory.** Generic name, strength and dose form as shown to the prescriber |

No single code is compulsory. A system that does not yet hold MDC sends ATC and text, or text alone, and is still conformant.

## The Malaysian Drug Code

MDC identifies a medicinal product in the MOH Drug Formulary and in MOH pharmacy systems.

**MDC is not published in this guide.** The guide names the code system so that the profiles can refer to it, and declares it with no content. To obtain MDC, write to **<datadigitalph@moh.gov.my>**. See [Terminology available on request](terminology-index.html#terminology-available-on-request).

**Layout.** MY Core uses the hyphenated layout of the MOH Drug Formulary: the seven-character ATC code, then four groups of three, three, two and three characters, separated by hyphens.

| | |
|---|---|
| Example | `R06AA52-110-L21-01-XXX` |
| Drug | Diphenhydramine Hydrochloride 14mg/5ml Expectorant |
| First seven characters | `R06AA52`, the ATC code |

The older seventeen-character layout without hyphens, for example `J01FA10011P4001XX`, is not used in MY Core. The same product in the hyphenated layout is `J01FA10-011-P40-01-XXX`.

**What a validator does with an MDC code.** Because the codes are not published here, a validator cannot check that an MDC code exists unless MDC has been loaded into it. It checks the layout only, and reports a wrong layout as a warning (invariant `my-core-mdc-1`).

**PROVISIONAL.** The address of the MDC code system is assigned by this guide and stays provisional until the owner of MDC confirms it. Hold it in configuration.

## The prescription

| Element | Rule |
|---|---|
| `identifier` | Compulsory. The prescription number, in the namespace `https://id.kkmhub.moh.gov.my/order/{facilityCode}` |
| `status`, `intent` | Compulsory |
| `category` | `inpatient`, `outpatient` or `discharge` |
| `medication[x]` | Compulsory. A reference to a MY Core Medication, or a coded concept when only text or a single code is held |
| `subject` | Compulsory. The patient |
| `authoredOn`, `requester` | Compulsory. When it was written and by whom |
| `dosageInstruction` | Compulsory, at least one |
| `dosageInstruction.text` | Compulsory. The instruction as the prescriber wrote it |
| `dosageInstruction.timing.code` | Frequency, from the PhIS frequency list |
| `dosageInstruction.route` | Route, from the PhIS route list |
| `dispenseRequest` | Quantity, supply duration and validity, where held |

## Dose lists

Four lists from the Pharmacy Information System (PhIS) are republished unchanged from the v2.0 line. All four are **PROVISIONAL** and bound as extensible: a system may send a concept the list does not carry.

| List | Concepts | Used on |
|---|---|---|
| [PhIS Dose Frequency](ValueSet-phis-frequency-my-core.html) | 230 | `dosageInstruction.timing.code` |
| [PhIS Route Of Administration](ValueSet-phis-route-my-core.html) | 87 | `dosageInstruction.route`, and the route of a vaccination |
| [PhIS Unit Of Measure](ValueSet-phis-uom-my-core.html) | 72 | Dose and quantity units |
| [Drug Dose Form](ValueSet-drug-dose-form-my-core.html) | 118 | `Medication.form` |

## In the clinical summary

The medication section of the [Clinical Summary](clinical-summary.html) accepts Medication Statements and Prescriptions. A discharge summary normally lists the discharge prescriptions.

## Examples

- [Example - Diphenhydramine expectorant (drug)](Medication-ExampleDiphenhydramineExpectorant.html): a drug with MDC and ATC codes
- [Example - Discharge prescription](MedicationRequest-ExampleDischargePrescription.html): a prescription that points to it, with PhIS frequency and route
- [Example - Discharge medication without MDC](MedicationStatement-ExampleDischargeAmoxicillin.html): a medication statement from a system that holds no MDC, coded with ATC and text
