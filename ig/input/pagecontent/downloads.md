# Downloads

## Intended publication outputs

Implementation partners should be able to obtain:

- the rendered guide from GitHub Pages
- the FHIR package from GitHub Releases once tagged releases are published
- machine-readable profiles, extensions, terminology artefacts, questionnaires, and examples from the repository

## Recommended consumption sequence

1. Read the national chapters in the rendered guide.
2. Inspect or download the package and load it into validation tooling.
3. Review the artefact index and example instances.
4. Use the repository test pack to begin local conformance checking.

## Publication locations

- [GitHub repository](https://github.com/datateamdigitalhealthdivision/mycore-v2)
- [GitHub releases](https://github.com/datateamdigitalhealthdivision/mycore-v2/releases)
- [Artefact Index](artifacts.html)

## Publication history note

The canonical root for this guide is `https://standards.moh.gov.my/fhir/my-core`. During the current GitHub Pages phase, the rendered HTML site is a draft publication route and does not replace the canonical URLs embedded in the artefacts.

## Terminology downloads

{% include terminology-table-downloads.md %}

## Terminology available on request

Three terminologies used by MY Core are not published in this guide. Each can be requested.

| Terminology | Owner | In this guide |
|---|---|---|
| **SNOMED CT** | SNOMED International. The National Release Centre is the Health Informatics Centre, Planning Division, MOH | Referenced by URL. No content published |
| **ICD-11 MMS** | World Health Organization | Referenced by URL. No content published |
| **Malaysian Drug Code (MDC)** | Ministry of Health Malaysia | Named as a code system with no content. The codes are not published |

To request any of them, write to **<datadigitalph@moh.gov.my>**.

## Terminology referenced but not redistributed here

| Terminology | How to obtain it |
|---|---|
| **LOINC** | Freely available from Regenstrief under the LOINC licence, with attribution. This guide enumerates LOINC codes in value sets and concept maps; it does not redistribute or modify the LOINC table. |
| **WHO ATC** | WHO Collaborating Centre for Drug Statistics Methodology. Referenced by canonical URL. |
| **ICD-10** | WHO licence terms apply. Referenced as a naming system for casemix continuity only. |
| **RadLex** | RSNA, free to use with attribution. |
| **DICOM** | NEMA PS3.16. Referenced by canonical URL. |
| **UCUM** | Regenstrief. Referenced with `content = not-present`, per FHIR convention. |
| **ICD-9-CM Volume 3** | US public domain (CMS). Published in full by this guide. |

## Technical publication metadata

### Intellectual property statements

{% include ip-statements.xhtml %}

### Dependency table

{% include dependency-table.xhtml %}

### Global profiles table

{% include globals-table.xhtml %}

### Cross-version analysis

{% include cross-version-analysis.xhtml %}
