# Vaccination and ICVP

New in 2.2. Two vaccination records are published, because one record cannot do both jobs.

| Profile | What it is | Use it for |
|---|---|---|
| [MY Core Vaccination](StructureDefinition-immunization-my-core.html) | Any vaccination given to a patient | The immunisation section of the [Clinical Summary](clinical-summary.html), and every routine vaccination |
| [MY Core ICVP Vaccination](StructureDefinition-immunization-icvp-my-core.html) | A vaccination that can back a WHO international certificate. **PROVISIONAL** | Yellow fever and poliomyelitis vaccinations given for travel |

## Why there are two

The ICVP is the International Certificate of Vaccination or Prophylaxis: the WHO "yellow card" under the International Health Regulations.

WHO publishes a FHIR profile for the vaccination behind a digital ICVP. That profile accepts a vaccination only when:

- the vaccine carries a product identifier from the WHO prequalification catalogue; and
- the vaccine is of a type WHO lists for the certificate. In WHO's 0.2.0 release the certificate diseases are yellow fever and poliomyelitis.

An ordinary childhood or adult vaccination meets neither condition, so it cannot be written on the WHO profile. It goes on MY Core Vaccination.

## MY Core Vaccination

| Element | Rule |
|---|---|
| `status` | Compulsory |
| `vaccineCode` | Compulsory. MDC by every system that holds it; WHO ATC (`J07…`) or the ICD-11 vaccine code alongside where known; SNOMED CT optional |
| `vaccineCode.text` | Compulsory. The vaccine name as recorded |
| `patient` | Compulsory. A MY Core Patient |
| `occurrence[x]` | Compulsory. When the vaccine was given, a full date at least |
| `lotNumber` | Batch number as printed on the vial or pack |
| `manufacturer` | The manufacturer |
| `performer` | Who gave it, or the facility |
| `protocolApplied` | The disease targeted and the dose number |
| `route` | From the PhIS route list |

MDC is obtained on request. See [Medication](medication.html#the-malaysian-drug-code).

## MY Core ICVP Vaccination

Built directly on WHO's profile **DVC - WHO ICVP Immunization for IPS**, from the WHO package `smart.who.int.icvp` version 0.2.0. Everything WHO requires is inherited. MY Core adds four requirements, so that the record holds every item the certificate prints:

| Element | WHO profile | MY Core ICVP Vaccination |
|---|---|---|
| WHO product identifier (extension `productID`) | Compulsory | Inherited |
| `vaccineCode` | A WHO certificate vaccine type | Inherited |
| `patient` | A patient that meets the IPS patient profile | Inherited |
| `lotNumber` | Optional | **Compulsory** |
| `manufacturer` | Optional | **Compulsory** |
| `performer` | Optional | **Compulsory**, at least one |
| `protocolApplied.targetDisease` | Optional | **Compulsory**, at least one |

**The patient.** WHO fixes the patient to the international IPS patient profile, so this profile cannot restrict it to MY Core Patient. Send a MY Core Patient that carries a name and a date of birth. That patient satisfies both.

### What PROVISIONAL means here

- **WHO's guide is a draft.** WHO states on the guide that it is for demonstration and is not to be used for implementation. WHO can change or withdraw the profile.
- **The version is pinned.** MY Core depends on `smart.who.int.icvp` 0.2.0, the newest version on the FHIR package registry on 17 December 2026. WHO's own site shows a 0.3.0. That version is not on the registry, so a build cannot depend on it.
- **When WHO changes the profile**, this profile and every system built on it change with it. Hold the profile address in configuration.

### Where each certificate item comes from

The items are those of WHO's ICVP data model.

| Certificate item | WHO rule | Source in MY Core |
|---|---|---|
| Name | Compulsory | `Patient.name.text` |
| Date of birth | Compulsory | `Patient.birthDate` |
| Sex | Compulsory | `Patient.gender` |
| Nationality | Compulsory | The citizenship extension on the patient |
| National identification document | Compulsory | `Patient.identifier`, the MyKad number or the passport |
| Parent or guardian | Where applicable | `Patient.contact` |
| Disease | Compulsory | `Immunization.protocolApplied.targetDisease` |
| Vaccine or prophylaxis | Compulsory | `Immunization.vaccineCode` and the WHO product identifier |
| Date | Compulsory | `Immunization.occurrenceDateTime` |
| Manufacturer | Compulsory | `Immunization.manufacturer` |
| Batch number | Compulsory | `Immunization.lotNumber` |
| Supervising clinician | Optional | `Immunization.performer` |
| Issuing authority | Optional | Not on the vaccination record. Added by the service that issues the certificate |
| Certificate valid from and until | Compulsory | Not on the vaccination record. Worked out by the issuing service under the International Health Regulations |

### What this guide does not cover

Issuing the certificate. Signing it, producing the QR code and joining WHO's trust network belong to the certificate-issuing service and are outside MY Core. MY Core defines the vaccination record that service reads.

## Actor

[Vaccination Record Source](CapabilityStatement-MyCoreVaccinationSource.html) is the system role for a system that records vaccinations: an EMR, a clinic system or an immunisation registry.

## Example

[Example - Pneumococcal vaccination](Immunization-ExamplePneumococcalVaccination.html), on MY Core Vaccination. There is no worked example on the ICVP profile in 2.2: it would need a real WHO product identifier, and WHO's catalogue is not redistributed in this guide.
