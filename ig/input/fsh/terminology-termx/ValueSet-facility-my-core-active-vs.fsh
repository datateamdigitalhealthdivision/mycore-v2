ValueSet: facility_my_core_active_vs
Id: facility-my-core-active-vs
Title: "MOH Healthcare Facility — not retired"
Description: "NATIONAL. Facility codes that are not retired, for pickers and data entry. Provisional PROV- codes ARE included: a facility with a provisional code still admits patients and still issues MRNs. Do NOT use this for validation — retired facilities keep appearing in historical records. The filter is on conceptStatus (active or experimental), a property written on every code; before 2.2 it filtered on inactive = false, a value that was never written, so some terminology servers returned an empty expansion."
* ^url = "https://standards.moh.gov.my/fhir/my-core/ValueSet/facility-my-core-active-vs"
* ^version = "2.2.0"
* ^status = #active
* ^experimental = false
* ^publisher = "Data Team, Digital Health Division, Ministry of Health Malaysia"
* ^compose.inactive = false
* include codes from system https://standards.moh.gov.my/fhir/my-core/CodeSystem/facility-my-core where conceptStatus = "active"
* include codes from system https://standards.moh.gov.my/fhir/my-core/CodeSystem/facility-my-core where conceptStatus = "experimental"
