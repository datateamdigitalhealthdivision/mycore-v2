# Licence and Legal

## This guide

The Malaysian National MY Core Implementation Guide is published by the Data Team, Digital Health Division, Ministry of Health Malaysia.

The guide itself, including its narrative pages, profiles, extensions, examples and national terminology, is released under the **Apache License 2.0**. You may use, copy, modify and redistribute it, including commercially, provided you retain the licence and attribution notices.

Attribution to the Ministry of Health Malaysia is requested when the guide or its terminology is reused.

Full licence text: [`LICENSE`](https://github.com/datateamdigitalhealthdivision/mycore-v2/blob/main/LICENSE)

## National terminology

Code systems, value sets, concept maps and naming systems published by this guide are MOH-maintained and carry the guide's licence. There is no fee and no registration. Every artefact and its download links are listed on the [Terminology Index](terminology-index.html).

## Third-party terminology

MY Core **references** the standards below. It does not copy, modify or redistribute them, and nothing in this guide grants you any right to them. Obtain each from its owner, under that owner's terms.

| Standard | Owner | Terms |
|---|---|---|
| SNOMED CT | SNOMED International | Malaysia is a Member country, so there is no licence fee for use within Malaysia. Register with the National Release Centre (Health Informatics Centre, Planning Division, MOH) to obtain RF2 files. |
| LOINC | Regenstrief Institute | Free under the LOINC licence. Attribution required. LOINC content is not redistributed here. |
| ICD-11 MMS | World Health Organization | CC BY-ND 3.0 IGO. Referenced by canonical URL only. |
| ICD-10 | World Health Organization | WHO terms apply. Referenced for casemix continuity. |
| ICD-9-CM Volume 3 | US CMS | US Government public domain. Referenced by canonical URL. |
| DICOM | NEMA | Freely available. Referenced by canonical URL. |
| RadLex | RSNA | Free to use with attribution. |
| UCUM | Regenstrief Institute | Free. Declared `content = not-present`, per FHIR convention. |
| WHO ATC | WHO Collaborating Centre for Drug Statistics Methodology | Referenced by canonical URL on medication and vaccine codes. ATC content is not redistributed here. |
| WHO SMART ICVP | World Health Organization | CC BY-SA 3.0 IGO. A draft guide. A build dependency of the MY Core ICVP Vaccination profile only; its content is not copied into this guide. |
| HL7 FHIR R4 and HL7 Terminology | HL7 International | Creative Commons Public Domain (CC0). |

FHIR® and HL7® are registered trademarks of Health Level Seven International. Use of these marks does not constitute HL7 endorsement of this guide.

## Terminology available on request

Three terminologies used by MY Core are not published in this guide. Each can be requested.

| Terminology | Owner | In this guide |
|---|---|---|
| SNOMED CT | SNOMED International. The National Release Centre is the Health Informatics Centre, Planning Division, MOH | Referenced by URL. No SNOMED CT content is published |
| ICD-11 MMS | World Health Organization | Referenced by URL. No ICD-11 content is published |
| Malaysian Drug Code (MDC) | Ministry of Health Malaysia | Named as a code system with no content. MDC codes are not published |

To request any of them, write to **<datadigitalph@moh.gov.my>**.

## Canonical URLs

The canonical root for MY Core is `https://standards.moh.gov.my/fhir/my-core`. Canonical URLs are identity, not download addresses. They do not change if the guide moves hosting, and they are what belongs in a `system` or `valueSet` element in production data.

The rendered site on GitHub Pages is a publication route for the guide. It does not replace the canonical URLs embedded in the artefacts.

## Status of this release

Version 2.2 is published for vendor and provider review ahead of national adoption. Items subject to national policy are marked `PROVISIONAL` where they appear.

## Patient data

No example in this guide contains real patient data. Every identifier, name and clinical detail in the examples is fabricated for illustration.

## Contact

Feedback, terminology proposals and conformance questions go to the Data Team, Digital Health Division, Ministry of Health Malaysia, via the [repository](https://github.com/datateamdigitalhealthdivision/mycore-v2).
