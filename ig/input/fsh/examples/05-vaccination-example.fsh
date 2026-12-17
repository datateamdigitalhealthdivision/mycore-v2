// Worked example: vaccination. An ordinary vaccination record, as carried in the
// immunisation section of the clinical summary.

Instance: ExamplePneumococcalVaccination
InstanceOf: MyCoreImmunization
Usage: #example
Title: "Example - Pneumococcal vaccination"
Description: "An ordinary vaccination record. The vaccine carries the WHO ATC code and the text; a system that holds MDC sends the MDC code as well. Batch number, manufacturer and who gave it are recorded so that the record is complete."
* status = #completed
* vaccineCode.coding[atc] = http://www.whocc.no/atc#J07AL02
* vaccineCode.text = "Pneumococcal conjugate vaccine"
* patient = Reference(ExamplePatient)
* encounter = Reference(ExampleAdmission)
* occurrenceDateTime = "2026-08-28T09:50:00+08:00"
* primarySource = true
* lotNumber = "EXAMPLE-LOT-0001"
* manufacturer.display = "Example manufacturer"
* route = https://standards.moh.gov.my/fhir/my-core/CodeSystem/phis-route-my-core#IM
* performer.actor = Reference(ExampleDoctor)
* location = Reference(ExampleWard)
* protocolApplied.doseNumberPositiveInt = 1
