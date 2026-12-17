// MY Core 2.2 — clinical summary document: new artefacts.
// The Composition profile itself (composition-adt-my-core) and its section value
// set are edited in place under terminology-termx/ and are on the TermX
// back-port list (docs/termx-backport-2.2.md).

Alias: $VS-SUMMARY-TYPE = https://standards.moh.gov.my/fhir/my-core/ValueSet/summary-document-type-my-core
Alias: $CS-LIST-EMPTY   = http://terminology.hl7.org/CodeSystem/list-empty-reason

ValueSet: MyCoreSummaryDocumentTypeVS
Id: summary-document-type-my-core
Title: "MY Core Clinical Summary Document Types"
Description: """NATIONAL SELECTION. MOH-maintained selection of LOINC document
type codes for Composition.type on the MY Core Clinical Summary. The code says
which kind of summary the document is. Codes are maintained by Regenstrief; MOH
maintains only the selection. The binding is extensible: use one of these codes
when it fits, and another LOINC document type only when none does."""
* ^url = "https://standards.moh.gov.my/fhir/my-core/ValueSet/summary-document-type-my-core"
* ^version = "2.2.0"
* ^status = #active
* ^experimental = false
* ^compose.inactive = false
* $LOINC#18842-5 "Discharge summary"
* $LOINC#18761-7 "Transfer summary note"
* $LOINC#47039-3 "Hospital Admission history and physical note"
* $LOINC#67781-5 "Summarization of encounter note"
* $LOINC#59258-4 "Emergency department Discharge summary"
* $LOINC#34133-9 "Summary of episode note"
* $LOINC#60591-5 "Patient summary Document"

Invariant: my-core-summary-1
Description: "A compulsory section carries at least one entry, or an emptyReason that says why it has none."
Expression: "entry.exists() or emptyReason.exists()"
Severity: #error

Invariant: my-core-summary-2
Description: "Every summary names its encounter, except a patient summary (LOINC 60591-5)."
Expression: "encounter.exists() or type.coding.where(system = 'http://loinc.org' and code = '60591-5').exists()"
Severity: #error
