$ErrorActionPreference = 'Stop'

$RootDir = Split-Path -Parent $PSScriptRoot
$WorkspaceRoot = Split-Path -Parent $RootDir
$PagecontentDir = Join-Path $RootDir 'input/pagecontent'
New-Item -ItemType Directory -Force -Path $PagecontentDir | Out-Null

$PageMap = @{
  'docs/01-overview.md' = 'overview.md'
  'docs/02-governance-and-scope.md' = 'governance-and-scope.md'
  'docs/03-conformance-model.md' = 'conformance-model.md'
  'docs/04-profile-families.md' = 'profile-families.md'
  'docs/05-terminology-and-identifiers.md' = 'terminology-and-identifiers.md'
  'docs/14-terminology-index.md' = 'terminology-index.md'
  'docs/15-examples.md' = 'examples.md'
  'docs/16-capability-statements.md' = 'capability-statements.md'
  'docs/17-licence-and-legal.md' = 'licence-and-legal.md'
  'docs/18-change-log.md' = 'change-log.md'
  'docs/06-security-and-audit.md' = 'security-and-audit.md'
  'docs/07-conformance-testing.md' = 'conformance-testing.md'
  'docs/08-versioning-and-change-management.md' = 'versioning-and-change-management.md'
  'docs/09-implementation-partner-guide.md' = 'implementation-partner-guide.md'
  'docs/10-migration-from-v1.md' = 'migration-from-v1.md'
  'docs/11-endpoints-and-publication-model.md' = 'endpoints-and-publication-model.md'
  'annexes/identifier-and-naming/README.md' = 'annex-identifier-and-naming.md'
  'annexes/terminology/README.md' = 'annex-terminology.md'
  'annexes/publication-and-build/README.md' = 'annex-publication-and-build.md'
  'annexes/programme-content/README.md' = 'annex-programme-content.md'
  'annexes/legacy-reconciliation/README.md' = 'annex-legacy-reconciliation.md'
  'annexes/glossary.md' = 'glossary.md'
}

foreach ($entry in $PageMap.GetEnumerator()) {
  $source = Join-Path $WorkspaceRoot $entry.Key
  $destination = Join-Path $PagecontentDir $entry.Value
  if (-not (Test-Path $source)) {
    throw "Missing source page: $source"
  }
  Copy-Item -LiteralPath $source -Destination $destination -Force
}

$Index = @'
# Malaysian National MY Core Implementation Guide

This guide covers three use cases: **ADT and clinical summary**, **laboratory reports** including the EMR to LIS integration, and **radiology reports** including the EMR to RIS/PACS integration. It publishes the national terminology those use cases bind to.

Version 2.2 adds a clinical summary with every section of the International Patient Summary, medication and vaccination profiles, a DICOM data standard, and terminology downloads as CSV and Parquet.

This is the computable FHIR R4 core of the national MY Core repository, for implementation partners, integrators, testers and governance stakeholders who need a coherent national baseline to build and exchange against.

## Start here

For implementation, read in this order:

1. [Use Cases](use-cases-v21.html) — what this release covers and what it excludes
2. [Examples](examples.html) — three worked chains, end to end
3. [Capability Statements](capability-statements.html) — the actor your system is, and what it must support
4. [Profiles And Extensions](profile-families.html) — the thirty-five profiles, grouped into a shared spine, one group per use case, medication and vaccination, and consent
5. [Terminology Index](terminology-index.html) — every standard the guide uses, with download links for all national terminology

For review, start with the [Reviewer Guide](reviewer-guide.html).

## New in 2.2

- [Clinical Summary](clinical-summary.html) — one document for every kind of summary, with all sections of the International Patient Summary
- [Medication](medication.html) — the drug and the prescription, and the Malaysian Drug Code
- [Vaccination And ICVP](vaccination-and-icvp.html) — vaccination records, and the record behind a WHO international certificate
- [DICOM Data Standard](dicom-data-standard.html) — how image headers are written, including the accession number
- [Consent And Patient Access](consent-and-patient-access.html) — provisional building blocks
- [Downloads](downloads.html) — every terminology as JSON, XML, CSV and Parquet
- [Change Log](change-log.html) — what a system built on 2.1.1 must change

Before building, read the [Conformance Model](conformance-model.html) for what Must Support obliges, and [Endpoints And Publication Model](endpoints-and-publication-model.html) for the separation of publication and runtime.

## What is published here

| | |
|---|---|
| Resource profiles | 35, in six groups — spine, ADT, laboratory, radiology, medication and vaccination, consent |
| Extensions | 5 |
| Code systems | 49, carrying 14,462 concepts |
| Value sets | 343, including 291 pathology panel lists |
| Concept maps | 11 |
| Worked examples | 27, across three complete chains and the 2.2 additions |

Everything downloads as a FHIR package from [Downloads](downloads.html), or artefact by artefact from the [Terminology Index](terminology-index.html) and the [Artefact Index](artifacts.html).

## One-repository architecture

This guide is the computable publication core of a single repository that also holds the national narrative chapters, annexes, tests, mappings and source traceability required to maintain MY Core as a national baseline.

- [Repository root](https://github.com/datateamdigitalhealthdivision/mycore-v2)
- [National chapters in `docs/`](https://github.com/datateamdigitalhealthdivision/mycore-v2/tree/main/docs)
- [Technical annexes in `annexes/`](https://github.com/datateamdigitalhealthdivision/mycore-v2/tree/main/annexes)
- [Tests in `tests/`](https://github.com/datateamdigitalhealthdivision/mycore-v2/tree/main/tests)
- [Mappings in `mappings/`](https://github.com/datateamdigitalhealthdivision/mycore-v2/tree/main/mappings)

## Status

Version 2.2 is published for vendor and provider review ahead of national adoption. Items set by national policy are marked `PROVISIONAL` where they appear and should be held in configuration.

Changes since 2.1 are in the [Change Log](change-log.html). Licence terms, including third-party terminology, are in [Licence And Legal](licence-and-legal.html).
'@
Set-Content -LiteralPath (Join-Path $PagecontentDir 'index.md') -Value $Index -Encoding UTF8

$Annexes = @"
# Technical Annexes

The annexes complement the national chapters by recording the identifier, terminology, publication, programme-content, and reconciliation context required to maintain the guide responsibly.

## Annex pages

- [Identifier And Naming Annex](annex-identifier-and-naming.html)
- [Terminology Annex](annex-terminology.html)
- [Publication And Build Annex](annex-publication-and-build.html)
- [Programme Content Annex](annex-programme-content.html)
- [Legacy Reconciliation Annex](annex-legacy-reconciliation.html)
- [Glossary](glossary.html)
"@
Set-Content -LiteralPath (Join-Path $PagecontentDir 'annexes.md') -Value $Annexes -Encoding UTF8

# Literal here-string: the page contains backticks and Liquid tags that must not be expanded.
$Downloads = @'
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
'@
Set-Content -LiteralPath (Join-Path $PagecontentDir 'downloads.md') -Value $Downloads -Encoding UTF8
