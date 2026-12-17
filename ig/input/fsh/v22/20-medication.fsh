// MY Core 2.2 — medication: drug record and prescription.
// MedicationStatement (medicationstatement-my-core) is edited in place under
// terminology-termx/ and is on the TermX back-port list.

Alias: $CS-MDC          = https://standards.moh.gov.my/fhir/my-core/CodeSystem/malaysian-drug-code
Alias: $CS-ATC          = http://www.whocc.no/atc
Alias: $VS-DOSE-FORM    = https://standards.moh.gov.my/fhir/my-core/ValueSet/drug-dose-form-my-core
Alias: $VS-PHIS-ROUTE   = https://standards.moh.gov.my/fhir/my-core/ValueSet/phis-route-my-core
Alias: $VS-PHIS-FREQ    = https://standards.moh.gov.my/fhir/my-core/ValueSet/phis-frequency-my-core
Alias: $VS-PHIS-UOM     = https://standards.moh.gov.my/fhir/my-core/ValueSet/phis-uom-my-core
Alias: $CS-MEDREQ-CAT   = http://terminology.hl7.org/CodeSystem/medicationrequest-category

CodeSystem: MalaysianDrugCode
Id: malaysian-drug-code
Title: "Malaysian Drug Code (MDC)"
Description: """ON REQUEST. The Malaysian Drug Code (MDC) identifies a medicinal
product in the MOH Drug Formulary and in MOH pharmacy systems. This guide names
the code system so that profiles can refer to it. It does NOT publish the codes.
To obtain MDC, write to datadigitalph@moh.gov.my.

MDC codes are written in the hyphenated layout used by the MOH Drug Formulary:
the seven-character ATC code followed by four hyphen-separated groups of three,
three, two and three characters, for example R06AA52-110-L21-01-XXX. The older
seventeen-character layout without hyphens is not used in MY Core.

PROVISIONAL. The address of this code system is assigned by this guide and is
provisional until the owner of MDC confirms it."""
* ^url = "https://standards.moh.gov.my/fhir/my-core/CodeSystem/malaysian-drug-code"
* ^version = "2.2.0"
* ^status = #active
* ^experimental = false
* ^publisher = "Data Team, Digital Health Division, Ministry of Health Malaysia"
* ^caseSensitive = true
* ^content = #not-present

Invariant: my-core-mdc-1
Description: "An MDC code is written in the hyphenated layout of the MOH Drug Formulary, for example R06AA52-110-L21-01-XXX."
Expression: "code.matches('^[A-Z][0-9]{2}[A-Z]{2}[0-9]{2}-[0-9]{3}-[A-Z][0-9]{2}-[0-9A-Z]{2}-[0-9A-Z]{3}$')"
Severity: #warning

Profile: MyCoreMedication
Parent: Medication
Id: medication-my-core
Title: "MY Core Medication"
Description: "The drug itself: what was prescribed or taken. Coded with the Malaysian Drug Code (MDC) by every system that holds MDC, with the WHO ATC code alongside where known. MDC is not published in this guide and is obtained on request, so a system without MDC sends the ATC code and the text. The text is always present and is what the prescriber saw."
* ^version = "2.2.0"
* ^status = #draft
* code 1..1 MS
* code.coding MS
* code.coding ^slicing.discriminator[0].type = #value
* code.coding ^slicing.discriminator[0].path = "system"
* code.coding ^slicing.rules = #open
* code.coding contains mdc 0..1 MS and atc 0..1 MS and snomed 0..1
* code.coding[mdc] ^short = "Malaysian Drug Code. Sent by every system that holds MDC."
* code.coding[mdc].system = "https://standards.moh.gov.my/fhir/my-core/CodeSystem/malaysian-drug-code" (exactly)
* code.coding[mdc].code 1..1
* code.coding[mdc] obeys my-core-mdc-1
* code.coding[atc] ^short = "WHO ATC code."
* code.coding[atc].system = "http://www.whocc.no/atc" (exactly)
* code.coding[atc].code 1..1
* code.coding[snomed] ^short = "SNOMED CT, where the sender is licensed and holds it."
* code.coding[snomed].system = "http://snomed.info/sct" (exactly)
* code.text 1..1 MS
* code.text ^short = "Generic name, strength and dose form as shown to the prescriber."
* form MS
* form from $VS-DOSE-FORM (extensible)
* ingredient MS
* ingredient.item[x] MS
* ingredient.strength MS

Profile: MyCoreMedicationRequest
Parent: MedicationRequest
Id: medicationrequest-my-core
Title: "MY Core Prescription"
Description: "A prescription: one medication ordered for one patient, for an inpatient, an outpatient or at discharge. The medication is a MY Core Medication, referenced or contained, or a coded concept when only text and a code are held. Dose instructions always carry the text the prescriber wrote; the coded route and frequency use the PhIS lists, which are PROVISIONAL in 2.2."
* ^version = "2.2.0"
* ^status = #draft
* identifier 1..* MS
* identifier ^short = "Prescription number. System is https://id.kkmhub.moh.gov.my/order/{facilityCode}."
* identifier.system 1..1 MS
* identifier.value 1..1 MS
* status 1..1 MS
* intent 1..1 MS
* category MS
* category ^short = "inpatient | outpatient | discharge, from the HL7 medication request category codes."
* medication[x] 1..1 MS
* medication[x] only CodeableConcept or Reference(MyCoreMedication)
* subject 1..1 MS
* subject only Reference(MyCorePatient)
* encounter MS
* encounter only Reference(MyCoreEncounter)
* authoredOn 1..1 MS
* requester 1..1 MS
* requester only Reference(MyCorePractitioner or MyCorePractitionerRole or MyCoreOrganization)
* reasonCode MS
* reasonReference MS
* reasonReference only Reference(MyCoreCondition)
* dosageInstruction 1..* MS
* dosageInstruction.text 1..1 MS
* dosageInstruction.text ^short = "The dose instruction as the prescriber wrote it."
* dosageInstruction.timing MS
* dosageInstruction.timing.code MS
* dosageInstruction.timing.code from $VS-PHIS-FREQ (extensible)
* dosageInstruction.route MS
* dosageInstruction.route from $VS-PHIS-ROUTE (extensible)
* dosageInstruction.doseAndRate MS
* dosageInstruction.doseAndRate.dose[x] MS
* dispenseRequest MS
* dispenseRequest.quantity MS
* dispenseRequest.expectedSupplyDuration MS
* dispenseRequest.validityPeriod MS
