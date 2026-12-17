// MY Core 2.2 — vaccination.
//
// Two profiles:
//   immunization-my-core       the ordinary vaccination record, any vaccine.
//   immunization-icvp-my-core  a vaccination that can back a WHO International
//                              Certificate of Vaccination or Prophylaxis (ICVP).
//                              Built directly on WHO's draft profile.
//
// WHO's ICVP profile accepts only vaccines of an ICVP vaccine type (yellow fever
// and poliomyelitis in WHO's 0.2.0 release) that carry a product identifier from the
// WHO prequalification catalogue. It cannot hold an ordinary vaccination, which is
// why the general profile exists alongside it.

Alias: $WHO-ICVP-IMMUNIZATION = http://smart.who.int/icvp/StructureDefinition/Immunization-uv-ips-ICVP
Alias: $CS-ICD11              = http://id.who.int/icd/release/11/mms

RuleSet: MyCoreImmunizationCommon
* occurrence[x] 1..1 MS
* occurrence[x] ^short = "When the vaccine was given. A full date at least."
* lotNumber MS
* lotNumber ^short = "Batch number as printed on the vial or pack."
* manufacturer MS
* manufacturer.display MS
* performer MS
* performer.actor MS
* performer.actor only Reference(MyCorePractitioner or MyCorePractitionerRole or MyCoreOrganization)
* location MS
* location only Reference(MyCoreLocation)
* protocolApplied MS
* protocolApplied.targetDisease MS
* protocolApplied.doseNumber[x] MS

Profile: MyCoreImmunization
Parent: Immunization
Id: immunization-my-core
Title: "MY Core Vaccination"
Description: "A vaccination given to a patient, any vaccine. Used in the immunisation section of the MY Core Clinical Summary. The vaccine is coded with the Malaysian Drug Code (MDC) by every system that holds MDC, with the WHO ATC code or the ICD-11 vaccine code alongside where known; the text is always present. A vaccination that must back an international certificate uses MY Core ICVP Vaccination instead."
* ^version = "2.2.0"
* ^status = #draft
* status 1..1 MS
* statusReason MS
* vaccineCode 1..1 MS
* vaccineCode.coding MS
* vaccineCode.coding ^slicing.discriminator[0].type = #value
* vaccineCode.coding ^slicing.discriminator[0].path = "system"
* vaccineCode.coding ^slicing.rules = #open
* vaccineCode.coding contains mdc 0..1 MS and atc 0..1 MS and icd11 0..1 MS and snomed 0..1
* vaccineCode.coding[mdc] ^short = "Malaysian Drug Code. Sent by every system that holds MDC."
* vaccineCode.coding[mdc].system = "https://standards.moh.gov.my/fhir/my-core/CodeSystem/malaysian-drug-code" (exactly)
* vaccineCode.coding[mdc].code 1..1
* vaccineCode.coding[mdc] obeys my-core-mdc-1
* vaccineCode.coding[atc] ^short = "WHO ATC code (J07)."
* vaccineCode.coding[atc].system = "http://www.whocc.no/atc" (exactly)
* vaccineCode.coding[atc].code 1..1
* vaccineCode.coding[icd11] ^short = "ICD-11 MMS vaccine code (extension chapter, XM codes)."
* vaccineCode.coding[icd11].system = "http://id.who.int/icd/release/11/mms" (exactly)
* vaccineCode.coding[icd11].code 1..1
* vaccineCode.coding[snomed] ^short = "SNOMED CT, where the sender is licensed and holds it."
* vaccineCode.coding[snomed].system = "http://snomed.info/sct" (exactly)
* vaccineCode.text 1..1 MS
* vaccineCode.text ^short = "Vaccine name as recorded."
* patient 1..1 MS
* patient only Reference(MyCorePatient)
* encounter MS
* primarySource MS
* route MS
* route from $VS-PHIS-ROUTE (extensible)
* insert MyCoreImmunizationCommon

Profile: MyCoreImmunizationIcvp
Parent: $WHO-ICVP-IMMUNIZATION
Id: immunization-icvp-my-core
Title: "MY Core ICVP Vaccination"
Description: "A vaccination that can back a WHO International Certificate of Vaccination or Prophylaxis (ICVP). PROVISIONAL. Built directly on the WHO SMART ICVP profile 'DVC - WHO ICVP Immunization for IPS' (smart.who.int.icvp 0.2.0), which WHO publishes as a draft: when WHO changes it, this profile and every system built on it change with it. WHO's profile requires a vaccine of an ICVP vaccine type and a product identifier from the WHO prequalification catalogue. MY Core adds what the certificate needs and WHO's vaccination record leaves optional: the batch number, the manufacturer, the person or facility that gave the vaccine and the disease targeted. WHO fixes the patient reference to the IPS Patient profile; a MY Core Patient that carries a name and a date of birth satisfies both."
* ^version = "2.2.0"
* ^status = #draft
* insert MyCoreImmunizationCommon
* lotNumber 1..1
* manufacturer 1..1
* performer 1..*
* protocolApplied 1..*
* protocolApplied.targetDisease 1..*
