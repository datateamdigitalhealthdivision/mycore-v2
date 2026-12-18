Profile: MyCoreMedicationStatement
Parent: MedicationStatement
Id: medicationstatement-my-core
Title: "MY Core Medication Statement"
Description: "A medication the patient is taking or has taken, as recorded in a summary: the medication list at discharge, or medication the patient reports. It is a record, not an order; a prescription is a MY Core Prescription. From 2.2 the medication may be a MY Core Medication."
* ^version = "2.2.0"
* ^status = #draft
* status 1..1 MS
* medication[x] 1..1 MS
* medication[x] only CodeableConcept or Reference(MyCoreMedication)
* subject 1..1 MS
* context MS
* effective[x] MS
* dosage MS
* dosage.text MS
