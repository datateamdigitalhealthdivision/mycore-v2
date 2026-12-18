// MY Core 2.2 — accession number rules of the DICOM Data Standard, as invariants
// on identifier[accession] in the imaging order and radiology report profiles.

Invariant: my-core-accession-1
Description: "An accession number is at most 16 characters, the limit of the DICOM Accession Number attribute (0008,0050)."
Expression: "value.exists() implies value.length() <= 16"
Severity: #error

Invariant: my-core-accession-2
Description: "An accession number issued under the DICOM Data Standard is the facility's 4-character accession prefix (facility-my-core, property accessionPrefix) followed by a 12-digit counter. Accession numbers issued before a facility adopted the standard keep their original value."
Expression: "value.exists() implies value.matches('^[BCDFGHJKMNPQRSTVWXYZ][0-9BCDFGHJKMNPQRSTVWXYZ]{3}[0-9]{12}$')"
Severity: #warning
