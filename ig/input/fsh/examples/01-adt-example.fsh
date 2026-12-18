// Worked example: ADT. An inpatient admission and its discharge note,
// carried as a FHIR document.

Instance: ExampleAdmission
InstanceOf: MyCoreEncounterAdmission
Usage: #example
Title: "Example - Inpatient admission"
Description: "A four-day medical admission ending in discharge home."
* identifier.system = "https://id.kkmhub.moh.gov.my/encounter/11-10040013"
* identifier.value = "ADM-2026-004417"
* identifier.type = http://terminology.hl7.org/CodeSystem/v2-0203#VN
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#IMP "inpatient encounter"
* subject = Reference(ExamplePatient)
* period.start = "2026-08-24T09:15:00+08:00"
* period.end = "2026-08-28T11:00:00+08:00"
* serviceProvider = Reference(ExampleHospital)
* hospitalization.dischargeDisposition = http://terminology.hl7.org/CodeSystem/discharge-disposition#home "Home"
* location[0].location = Reference(ExampleAdmissionWard)
* location[0].status = #completed
* location[0].period.start = "2026-08-24T14:10:00+08:00"
* location[0].period.end = "2026-08-26T09:30:00+08:00"
* location[1].location = Reference(ExampleWard)
* location[1].status = #completed
* location[1].period.start = "2026-08-26T09:30:00+08:00"
* location[1].period.end = "2026-08-28T11:00:00+08:00"

Instance: ExampleAdmissionWard
InstanceOf: MyCoreLocation
Usage: #example
Title: "Example - Acute Medical Unit"
Description: "The ward the patient occupied on admission, before transfer to Medical Ward 3B. Present so the worked example demonstrates a transfer: the prior entry keeps its own period and is closed with status = completed rather than being overwritten."
* name = "Acute Medical Unit"
* status = #active
* mode = #instance
* type = http://terminology.hl7.org/CodeSystem/v3-RoleCode#HU "hospital unit"
* managingOrganization = Reference(ExampleHospital)

Instance: ExampleWard
InstanceOf: MyCoreLocation
Usage: #example
Title: "Example - Medical Ward 3B"
Description: "The ward the patient occupied."
* name = "Medical Ward 3B"
* status = #active
* mode = #instance
* type = http://terminology.hl7.org/CodeSystem/v3-RoleCode#HU "hospital unit"
* managingOrganization = Reference(ExampleHospital)

Instance: ExampleDischargeNote
InstanceOf: MyCoreAdtComposition
Usage: #example
Title: "Example - Discharge summary"
Description: "A discharge summary on the MY Core Clinical Summary. The type says it is a discharge summary. The three compulsory sections are present: problems and medications carry entries, and allergies states that nothing is known. Hospital-stay sections and an immunisation section follow. All section codes are LOINC."
* identifier.system = "https://id.kkmhub.moh.gov.my/document/11-10040013"
* identifier.value = "DS-2026-004417"
* status = #final
* type = http://loinc.org#18842-5 "Discharge summary"
* subject = Reference(ExamplePatient)
* encounter = Reference(ExampleAdmission)
* date = "2026-08-28T11:30:00+08:00"
* author = Reference(ExampleDoctor)
* title = "Discharge summary"
* custodian = Reference(ExampleHospital)
* section[problems].title = "Problem list"
* section[problems].code = http://loinc.org#11450-4 "Problem list - Reported"
* section[problems].text.status = #generated
* section[problems].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Community-acquired pneumonia, resolved.</p></div>"
* section[problems].entry[0] = Reference(ExamplePneumonia)
* section[allergies].title = "Allergies and intolerances"
* section[allergies].code = http://loinc.org#48765-2 "Allergies and adverse reactions Document"
* section[allergies].text.status = #generated
* section[allergies].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>No known allergies.</p></div>"
* section[allergies].emptyReason = http://terminology.hl7.org/CodeSystem/list-empty-reason#nilknown "Nil Known"
* section[medications].title = "Discharge medications"
* section[medications].code = http://loinc.org#10160-0 "History of Medication use Narrative"
* section[medications].text.status = #generated
* section[medications].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Amoxicillin 500 mg three times daily for five days. Diphenhydramine expectorant 10 ml three times daily for five days.</p></div>"
* section[medications].entry[0] = Reference(ExampleDischargeAmoxicillin)
* section[medications].entry[1] = Reference(ExampleDischargePrescription)
* section[immunizations].title = "Immunisations"
* section[immunizations].code = http://loinc.org#11369-6 "History of Immunization note"
* section[immunizations].text.status = #generated
* section[immunizations].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Pneumococcal conjugate vaccine given before discharge.</p></div>"
* section[immunizations].entry[0] = Reference(ExamplePneumococcalVaccination)
* section[admissionDiagnosis].title = "Admission diagnosis"
* section[admissionDiagnosis].code = http://loinc.org#46241-6 "Hospital admission diagnosis Narrative - Reported"
* section[admissionDiagnosis].text.status = #generated
* section[admissionDiagnosis].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Community-acquired pneumonia.</p></div>"
* section[hospitalCourse].title = "Hospital course"
* section[hospitalCourse].code = http://loinc.org#8648-8 "Hospital course note"
* section[hospitalCourse].text.status = #generated
* section[hospitalCourse].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Treated with intravenous antibiotics. Afebrile from day three. Oxygen saturation maintained on room air from day four.</p></div>"
* section[dischargeDiagnosis].title = "Discharge diagnosis"
* section[dischargeDiagnosis].code = http://loinc.org#11535-2 "Hospital discharge diagnosis note"
* section[dischargeDiagnosis].text.status = #generated
* section[dischargeDiagnosis].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Community-acquired pneumonia, resolved.</p></div>"
* section[dischargeDiagnosis].entry[0] = Reference(ExamplePneumonia)

Instance: ExamplePneumonia
InstanceOf: MyCoreCondition
Usage: #example
Title: "Example - Pneumonia"
Description: "The diagnosis for the admission, coded with ICD-11 MMS. Referenced from the problem list and the discharge diagnosis section."
* clinicalStatus = http://terminology.hl7.org/CodeSystem/condition-clinical#resolved "Resolved"
* verificationStatus = http://terminology.hl7.org/CodeSystem/condition-ver-status#confirmed "Confirmed"
* category = http://terminology.hl7.org/CodeSystem/condition-category#encounter-diagnosis "Encounter Diagnosis"
* code.coding[icd11] = http://id.who.int/icd/release/11/mms#CA40.Z "Pneumonia, organism unspecified"
* code.text = "Community-acquired pneumonia"
* subject = Reference(ExamplePatient)
* encounter = Reference(ExampleAdmission)
* onsetDateTime = "2026-08-22"
* recordedDate = "2026-08-24"

Instance: ExampleAdtDocument
InstanceOf: MyCoreDocumentBundle
Usage: #example
Title: "Example - ADT discharge document"
Description: "The complete discharge note as a FHIR document. The Composition is the first entry and every resource it references is present in the same Bundle."
* identifier.system = "https://id.kkmhub.moh.gov.my/document/11-10040013"
* identifier.value = "DS-2026-004417"
* type = #document
* timestamp = "2026-08-28T11:30:00+08:00"
// Entry fullUrls are absolute so that the relative references inside each
// resource (Patient/ExamplePatient and so on) resolve against them. Every
// resource the Composition reaches, directly or through the Encounter, is
// present as an entry.
* entry[0].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/Composition/ExampleDischargeNote"
* entry[0].resource = ExampleDischargeNote
* entry[1].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/Patient/ExamplePatient"
* entry[1].resource = ExamplePatient
* entry[2].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/Encounter/ExampleAdmission"
* entry[2].resource = ExampleAdmission
* entry[3].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/Practitioner/ExampleDoctor"
* entry[3].resource = ExampleDoctor
* entry[4].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/Organization/ExampleHospital"
* entry[4].resource = ExampleHospital
* entry[5].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/Location/ExampleAdmissionWard"
* entry[5].resource = ExampleAdmissionWard
* entry[6].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/Location/ExampleWard"
* entry[6].resource = ExampleWard
* entry[7].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/Condition/ExamplePneumonia"
* entry[7].resource = ExamplePneumonia
* entry[8].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/MedicationStatement/ExampleDischargeAmoxicillin"
* entry[8].resource = ExampleDischargeAmoxicillin
* entry[9].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/MedicationRequest/ExampleDischargePrescription"
* entry[9].resource = ExampleDischargePrescription
* entry[10].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/Medication/ExampleDiphenhydramineExpectorant"
* entry[10].resource = ExampleDiphenhydramineExpectorant
* entry[11].fullUrl = "https://sandbox.myehr.kkmhub.moh.gov.my/fhir/r4/Immunization/ExamplePneumococcalVaccination"
* entry[11].resource = ExamplePneumococcalVaccination
