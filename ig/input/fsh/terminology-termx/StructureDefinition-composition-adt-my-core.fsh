Profile: MyCoreAdtComposition
Parent: Composition
Id: composition-adt-my-core
Title: "MY Core Clinical Summary"
Description: "One clinical summary document for every kind of summary: discharge summary, transfer summary, admission note, encounter summary and patient summary. Composition.type says which kind it is and Composition.title states it in words. The sections are the sixteen sections of the HL7 International Patient Summary (IPS 2.0.1) plus four hospital-stay sections (admission diagnosis, hospital course, discharge studies, discharge diagnosis). Problems, allergies and medications are compulsory in every summary, as in the IPS; each may state that nothing is known instead of carrying entries. Section codes are standard LOINC throughout, continuing the choice made by the 2016 MyHIX discharge summary profile, and all twenty-one PERDS2015 fields still map without local extensions beyond ethnicity, religion and district. Until 2.1.1 this profile was titled MY Core ADT Note; its identifier and canonical URL are unchanged."
* ^version = "2.2.0"
* ^status = #draft
* obeys my-core-summary-2
* identifier 1..1 MS
* status 1..1 MS
* type 1..1 MS
* type from $VS-SUMMARY-TYPE (extensible)
* type ^short = "LOINC document type. Says which kind of summary this is: 18842-5 discharge summary, 18761-7 transfer summary, 47039-3 admission note, 67781-5 encounter summary, 60591-5 patient summary."
* subject 1..1 MS
* encounter MS
* encounter ^short = "The encounter the summary is about. Required for every summary except a patient summary (60591-5), which is not tied to one encounter."
* date 1..1 MS
* author 1..* MS
* title 1..1 MS
* title ^short = "Human-readable title that states the kind of summary, for example Discharge summary or Encounter summary."
* attester MS
* custodian 1..1 MS
* section MS
* section.title MS
* section.code 1..1 MS
* section.code from $VS-ADT-SECTION (required)
* section.code ^short = "LOINC. One of the twenty section codes: the sixteen IPS sections and the four hospital-stay sections of the HL7 Europe Hospital Discharge Report structure, which are also the codes the 2016 MyHIX CDA profile used."
* section.text MS
* section.entry MS
* section.emptyReason MS
* section ^slicing.discriminator.type = #pattern
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section ^slicing.ordered = false
* section ^slicing.description = "One slice per section code. A section code may appear once."
* section contains
    problems 1..1 MS and
    allergies 1..1 MS and
    medications 1..1 MS and
    immunizations 0..1 MS and
    results 0..1 MS and
    procedures 0..1 MS and
    medicalDevices 0..1 MS and
    advanceDirectives 0..1 MS and
    alerts 0..1 MS and
    functionalStatus 0..1 MS and
    pastProblems 0..1 MS and
    pregnancyHistory 0..1 MS and
    patientStory 0..1 MS and
    planOfCare 0..1 MS and
    socialHistory 0..1 MS and
    vitalSigns 0..1 MS and
    admissionDiagnosis 0..1 MS and
    hospitalCourse 0..1 MS and
    dischargeStudies 0..1 MS and
    dischargeDiagnosis 0..1 MS

// ---- Compulsory in every summary (IPS required sections) -------------------
* section[problems] ^short = "Problem list. Compulsory. Carries entries, or emptyReason when nothing is known."
* section[problems].code = $LOINC#11450-4
* section[problems].entry only Reference(MyCoreCondition)
* section[problems] obeys my-core-summary-1
* section[allergies] ^short = "Allergies and intolerances. Compulsory. Carries entries, or emptyReason when nothing is known."
* section[allergies].code = $LOINC#48765-2
* section[allergies].entry only Reference(MyCoreAllergyIntolerance)
* section[allergies] obeys my-core-summary-1
* section[medications] ^short = "Medication summary. Compulsory. Carries entries, or emptyReason when nothing is known."
* section[medications].code = $LOINC#10160-0
* section[medications].entry only Reference(MyCoreMedicationStatement or MyCoreMedicationRequest)
* section[medications] obeys my-core-summary-1

// ---- Recommended by the IPS --------------------------------------------------
* section[immunizations] ^short = "Immunisations."
* section[immunizations].code = $LOINC#11369-6
* section[immunizations].entry only Reference(MyCoreImmunization)
* section[results] ^short = "Relevant results: laboratory and imaging."
* section[results].code = $LOINC#30954-2
* section[results].entry only Reference(MyCoreObservationLabResult or MyCoreDiagnosticReportLab or MyCoreDiagnosticReportImaging)
* section[procedures] ^short = "History of procedures."
* section[procedures].code = $LOINC#47519-4
* section[procedures].entry only Reference(MyCoreProcedure)
* section[medicalDevices] ^short = "Medical devices in use, including implants."
* section[medicalDevices].code = $LOINC#46264-8
* section[medicalDevices].entry only Reference(DeviceUseStatement)

// ---- Optional in the IPS -----------------------------------------------------
* section[advanceDirectives] ^short = "Advance directives."
* section[advanceDirectives].code = $LOINC#42348-3
* section[advanceDirectives].entry only Reference(Consent)
* section[alerts] ^short = "Alerts: anything a clinician must know before treating."
* section[alerts].code = $LOINC#104605-1
* section[alerts].entry only Reference(Flag)
* section[functionalStatus] ^short = "Functional status."
* section[functionalStatus].code = $LOINC#47420-5
* section[functionalStatus].entry only Reference(MyCoreCondition or ClinicalImpression)
* section[pastProblems] ^short = "History of past illness: problems that are resolved or inactive."
* section[pastProblems].code = $LOINC#11348-0
* section[pastProblems].entry only Reference(MyCoreCondition)
* section[pregnancyHistory] ^short = "Pregnancy status and history."
* section[pregnancyHistory].code = $LOINC#10162-6
* section[pregnancyHistory].entry only Reference(Observation)
* section[patientStory] ^short = "Patient story: the patient's own goals, preferences and priorities."
* section[patientStory].code = $LOINC#81338-6
* section[planOfCare] ^short = "Plan of care, including follow-up."
* section[planOfCare].code = $LOINC#18776-5
* section[planOfCare].entry only Reference(CarePlan or ServiceRequest or Appointment or ImmunizationRecommendation)
* section[socialHistory] ^short = "Social history, for example tobacco and alcohol use."
* section[socialHistory].code = $LOINC#29762-2
* section[socialHistory].entry only Reference(Observation)
* section[vitalSigns] ^short = "Vital signs."
* section[vitalSigns].code = $LOINC#8716-3
* section[vitalSigns].entry only Reference(MyCoreObservationVitals)

// ---- Hospital-stay sections (not in the IPS) ---------------------------------
* section[admissionDiagnosis] ^short = "Admission diagnosis. Used in admission, transfer and discharge summaries."
* section[admissionDiagnosis].code = $LOINC#46241-6
* section[admissionDiagnosis].entry only Reference(MyCoreCondition)
* section[hospitalCourse] ^short = "Hospital course. Narrative."
* section[hospitalCourse].code = $LOINC#8648-8
* section[dischargeStudies] ^short = "Studies done during the stay, summarised at discharge."
* section[dischargeStudies].code = $LOINC#11493-4
* section[dischargeStudies].entry only Reference(MyCoreObservationLabResult or MyCoreDiagnosticReportLab or MyCoreDiagnosticReportImaging)
* section[dischargeDiagnosis] ^short = "Discharge diagnosis."
* section[dischargeDiagnosis].code = $LOINC#11535-2
* section[dischargeDiagnosis].entry only Reference(MyCoreCondition)
