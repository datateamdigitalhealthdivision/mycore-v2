// Worked example: medication. The drug, the discharge prescription for it, and
// a second discharge medication recorded as a statement without MDC.

Instance: ExampleDiphenhydramineExpectorant
InstanceOf: MyCoreMedication
Usage: #example
Title: "Example - Diphenhydramine expectorant (drug)"
Description: "A drug coded with the Malaysian Drug Code in the hyphenated layout of the MOH Drug Formulary, with the WHO ATC code alongside and the text the prescriber saw."
* code.coding[mdc] = https://standards.moh.gov.my/fhir/my-core/CodeSystem/malaysian-drug-code#R06AA52-110-L21-01-XXX "Diphenhydramine Hydrochloride 14mg/5ml Expectorant"
* code.coding[atc] = http://www.whocc.no/atc#R06AA52
* code.text = "Diphenhydramine Hydrochloride 14 mg/5 ml Expectorant"

Instance: ExampleDischargePrescription
InstanceOf: MyCoreMedicationRequest
Usage: #example
Title: "Example - Discharge prescription"
Description: "A prescription written at discharge. The drug is referenced; the dose instruction carries the prescriber's text and the PhIS codes for route and frequency."
* identifier.system = "https://id.kkmhub.moh.gov.my/order/11-10040013"
* identifier.value = "RX-2026-0098127"
* status = #active
* intent = #order
* category = http://terminology.hl7.org/CodeSystem/medicationrequest-category#discharge "Discharge"
* medicationReference = Reference(ExampleDiphenhydramineExpectorant)
* subject = Reference(ExamplePatient)
* encounter = Reference(ExampleAdmission)
* authoredOn = "2026-08-28T10:40:00+08:00"
* requester = Reference(ExampleDoctor)
* reasonReference = Reference(ExamplePneumonia)
* dosageInstruction.text = "10 ml three times daily for five days"
* dosageInstruction.timing.code = https://standards.moh.gov.my/fhir/my-core/CodeSystem/phis-frequency-my-core#TID "TDS (3 times a day)"
* dosageInstruction.route = https://standards.moh.gov.my/fhir/my-core/CodeSystem/phis-route-my-core#ORAL "Oral"
* dosageInstruction.doseAndRate.doseQuantity = 10 'mL' "ml"
* dispenseRequest.quantity = 150 'mL' "ml"
* dispenseRequest.expectedSupplyDuration = 5 'd' "days"

Instance: ExampleDischargeAmoxicillin
InstanceOf: MyCoreMedicationStatement
Usage: #example
Title: "Example - Discharge medication without MDC"
Description: "A discharge medication recorded as a statement by a system that does not hold MDC. It carries the WHO ATC code and the text. That is conformant: MDC is sent by systems that hold it."
* status = #active
* medicationCodeableConcept.coding = http://www.whocc.no/atc#J01CA04
* medicationCodeableConcept.text = "Amoxicillin 500 mg capsule"
* subject = Reference(ExamplePatient)
* context = Reference(ExampleAdmission)
* effectivePeriod.start = "2026-08-28"
* effectivePeriod.end = "2026-09-02"
* dosage.text = "500 mg three times daily for five days"
