// Worked example: consent. PROVISIONAL, as the profile is.

Instance: ExampleSharingConsent
InstanceOf: MyCoreConsent
Usage: #example
Title: "Example - Consent to share"
Description: "PROVISIONAL. A patient permits the hospital to share their records. The record names the decision, not the rules: policyRule carries text because MOH has not yet published a consent policy with its own address."
* status = #active
* scope = http://terminology.hl7.org/CodeSystem/consentscope#patient-privacy "Privacy Consent"
* category = http://terminology.hl7.org/CodeSystem/consentcategorycodes#idscl "Information Disclosure"
* patient = Reference(ExamplePatient)
* dateTime = "2026-08-24T09:20:00+08:00"
* performer = Reference(ExamplePatient)
* organization = Reference(ExampleHospital)
* policyRule.text = "Hospital consent form for sharing of health records (example)"
* provision.type = #permit
* provision.period.start = "2026-08-24"
* provision.actor.role = http://terminology.hl7.org/CodeSystem/v3-RoleClass#PROV "healthcare provider"
* provision.actor.reference = Reference(ExampleHospital)
* provision.purpose = http://terminology.hl7.org/CodeSystem/v3-ActReason#TREAT "treatment"
