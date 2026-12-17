# DICOM Data Standard

**Status: PROVISIONAL.** New in 2.2. This page sets how MOH facilities write the header fields of the images they create, so that an order, its images and its report can be matched across hospitals. Three rules are compulsory. Everything else is a *should*: follow it in new installations and when a system is reconfigured.

The FHIR profiles in this guide govern what is sent to the national repository. This page governs what is written inside the image files themselves, by the radiology information system (RIS), the scanners and the PACS or VNA. The two must agree, field for field. The [mapping table](#fhir-to-dicom-mapping) shows where each value appears on both sides.

## The three compulsory rules

| # | Rule | Why |
|---|---|---|
| 1 | The **accession number** is the facility's 4-character accession prefix followed by a 12-digit counter, 16 characters in all, and the same value is sent in FHIR and in DICOM. | The accession number ties the order, the images and the report together. DICOM allows 16 characters for it and no more. |
| 2 | The **Study Instance UID** is created once and never changed by any PACS, VNA, gateway or migration. | It is the only identifier of the study that every system shares. A changed UID is a different study. |
| 3 | The **Patient ID** is sent together with its **issuer**. | A medical record number means nothing without the facility that issued it. |

## Accession number

An accession number is the RIS's ticket number for one imaging order. It travels to the scanner on the worklist, comes back inside every image, and is printed on the report.

**Format.** `PPPPNNNNNNNNNNNN`

| Part | Length | Content |
|---|---|---|
| `PPPP` | 4 | The facility's accession prefix |
| `NNNNNNNNNNNN` | 12 | A counter issued by that facility's RIS, digits only, padded with leading zeros |

**The prefix.** Every facility in [`facility-my-core`](CodeSystem-facility-my-core.html) carries its prefix in the `accessionPrefix` property. A prefix is four characters, begins with a letter, and uses capital consonants and digits only, so that it cannot spell a word and cannot be confused with the counter. It is assigned once, never changed and never given to another facility. Look it up; do not work it out from the facility code. The whole list is in the facility table on the [Downloads](downloads.html) page.

**The counter.** The RIS issues it. It is unique within the facility for ever and is never reused. Receivers treat it as an opaque number: a facility may build a date into it, but nobody may read meaning out of it.

**Example.** Hospital Tengku Ampuan Rahimah has facility code `11-10040013` and accession prefix `F23V`. Its 731st accession number is `F23V000000000731`.

**The issuer is still sent.** In FHIR the identifier `system` is `https://id.kkmhub.moh.gov.my/accession/{facilityCode}`. In DICOM the Issuer of Accession Number Sequence (0008,0051) carries the facility code in Local Namespace Entity ID (0040,0031). The prefix makes the number unique nationally on its own; the issuer says who issued it without a lookup.

**Numbers already issued.** An accession number issued before a facility adopted this standard keeps its value. It is never rewritten. The FHIR profiles therefore check the national format as a warning and the 16-character limit as an error.

**What this replaces.** Until 2.1.1 the radiology conformance material recommended the facility code, then the date, then a sequence number, and the example in this guide used that pattern (`11-10040013-20260824-000731`, 27 characters). Facility codes are 11 or 12 characters, so the pattern could not fit in 16. It is withdrawn.

## Patient

| Field | Tag | Rule | Level |
|---|---|---|---|
| Patient's Name | (0010,0010) | The full name exactly as on the MyKad or passport, in capital letters, in the first (family name) part. The other parts are left empty. No titles. Example: `AHMAD BIN ALI` | Should |
| Patient ID | (0010,0020) | The hospital medical record number, exactly as sent in FHIR | **Shall** |
| Issuer of Patient ID | (0010,0021) | The facility code of the facility that issued the medical record number, from `facility-my-core` | **Shall** |
| Other Patient IDs Sequence | (0010,1002) | The MyKad number, 12 digits without hyphens, or the passport number. The issuer is the last part of the identifier's FHIR namespace in capitals: `NRIC` for a MyKad number, `PASSPORT-` and the country's three-letter code for a passport, for example `PASSPORT-IDN`. Type of Patient ID (0010,0022) is `TEXT` | Should |
| Patient's Birth Date | (0010,0030) | As on the identity document | Should |
| Patient's Sex | (0010,0040) | `M`, `F` or `O` | Should |

The medical record number stays the main patient ID because every PACS already works on it, and because newborns, foreign visitors and unidentified patients have no MyKad. The MyKad number travels as a second ID so that images can be matched nationally.

Malaysian names do not divide reliably into a family name and a given name. Writing the whole name in one part, the same way in every hospital, is what makes two hospitals' images of the same person match.

## Order and study

| Field | Tag | Rule | Level |
|---|---|---|---|
| Accession Number | (0008,0050) | As above | **Shall** |
| Issuer of Accession Number Sequence | (0008,0051) | Local Namespace Entity ID (0040,0031) = the issuing facility's code | **Shall** |
| Study Instance UID | (0020,000D) | Created once. Never changed | **Shall** |
| Study Date and Study Time | (0008,0020), (0008,0030) | When acquisition started, in local time | Should |
| Timezone Offset From UTC | (0008,0201) | `+0800` | Should |
| Requested Procedure Code Sequence | (0032,1064) | The LOINC code from the LOINC/RSNA Radiology Playbook that the order carried: Code Value = the LOINC number, Coding Scheme Designator = `LN`, Code Meaning = the LOINC name | Should |
| Study Description | (0008,1030) | The name of the procedure ordered | Should |
| Placer Order Number | (0040,2016) | The EMR's order number, exactly as in the FHIR order | Should |
| Referring Physician's Name | (0008,0090) | Written the same way as the patient's name | Should |
| Institution Name | (0008,0080) | The facility name as displayed in `facility-my-core` | Should |

## Series and equipment

| Field | Tag | Rule | Level |
|---|---|---|---|
| Modality | (0008,0060) | The DICOM term for the modality | Required by DICOM |
| Body Part Examined | (0018,0015) | A DICOM defined term | Should |
| Station Name | (0008,1010) | Unique within the facility | Should |
| AE Title | — | 16 characters or fewer, capitals, digits and underscore. Begin it with the facility's accession prefix, for example `F23V_CT01` | Should |

## General rules

- **Character set.** New systems declare Specific Character Set (0008,0005) as `ISO_IR 192` (UTF-8). Names are written in capital Latin letters so that older systems can still read them.
- **Length.** No value exceeds the length DICOM allows for its field. A system never shortens an identifier to make it fit; it reports the fault.
- **Separators.** Identifiers contain no spaces and no backslash.

## FHIR to DICOM mapping

| FHIR element | DICOM field | Tag |
|---|---|---|
| `Patient.identifier[mrn].value` | Patient ID | (0010,0020) |
| `Patient.identifier[mrn].system`, the facility code at the end | Issuer of Patient ID | (0010,0021) |
| `Patient.identifier[nric].value`, `Patient.identifier[passport].value` | Other Patient IDs Sequence | (0010,1002) |
| `Patient.name.text` | Patient's Name | (0010,0010) |
| `Patient.birthDate` | Patient's Birth Date | (0010,0030) |
| `Patient.gender` | Patient's Sex: `male` to `M`, `female` to `F`, `other` and `unknown` to `O` | (0010,0040) |
| `ServiceRequest.identifier[accession].value` | Accession Number | (0008,0050) |
| `ServiceRequest.identifier[accession].system`, the facility code at the end | Issuer of Accession Number Sequence | (0008,0051) |
| `ServiceRequest.identifier[placerOrder].value` | Placer Order Number | (0040,2016) |
| `ServiceRequest.code`, the LOINC coding | Requested Procedure Code Sequence | (0032,1064) |
| `ImagingStudy.identifier`, the `urn:oid` value | Study Instance UID | (0020,000D) |
| `ImagingStudy.identifier`, the accession number | Accession Number | (0008,0050) |
| `ImagingStudy.started` | Study Date and Study Time | (0008,0020), (0008,0030) |
| `ImagingStudy.series.uid` | Series Instance UID | (0020,000E) |
| `ImagingStudy.series.modality` | Modality | (0008,0060) |
| `ImagingStudy.series.bodySite` | Body Part Examined | (0018,0015) |
| `ImagingStudy.series.instance.uid` | SOP Instance UID | (0008,0018) |
| `ImagingStudy.series.instance.sopClass` | SOP Class UID | (0008,0016) |
| `DiagnosticReport.identifier[accession].value` | Accession Number | (0008,0050) |

## Image retrieval

Images are retrieved over DICOMweb. A PACS or VNA publishes its service address in a [MY Core DICOMweb Endpoint](StructureDefinition-endpoint-dicomweb-my-core.html); the QIDO-RS, WADO-RS and STOW-RS paths are relative to that address.

## What this page does not set

De-identification, image compression and transfer syntaxes, structured reports and the retention of images. These remain with the radiology programme.

## Where the rules are checked

| Rule | Checked by |
|---|---|
| Accession number is 16 characters or fewer | Invariant `my-core-accession-1` (error) on the imaging order and the radiology report |
| Accession number has the national format | Invariant `my-core-accession-2` (warning) on the same profiles |
| Facility prefix | Property `accessionPrefix` of `facility-my-core` |
| Accession namespace | Naming system [`accession-number`](NamingSystem-accession-number.html) |
