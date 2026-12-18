# Consent and Patient Access

New in 2.2. **Everything on this page is PROVISIONAL.** It publishes building blocks. It does not set policy.

Who may see a patient's record, whether patients opt in or opt out, and which legal basis applies are decisions for the Ministry of Health. None of them is made here. The building blocks are published early so that vendors can see their shape. They will change when the policy is published. Hold them in configuration, and do not build a consent workflow on them yet.

## What is published

| Building block | What it is | Requested in |
|---|---|---|
| [MY Core Consent](StructureDefinition-consent-my-core.html) | A record that a patient permitted or refused the sharing of their health information | Issue #24 |
| A consent step in each use case | Where a consent check sits in the ADT, laboratory and radiology flows | Issue #25 |
| Patient summary | The [Clinical Summary](clinical-summary.html) with document type `60591-5` | Issue #26 |
| [Personal Health Record](CapabilityStatement-MyCorePhrClient.html) actor | The system role for a personal health record application. MySejahtera is the national application in this role | Issue #27 |

## MY Core Consent

The profile records a decision. It does not define the rules.

| Element | Rule | Meaning |
|---|---|---|
| `status` | Compulsory | Whether the consent is active |
| `scope` | Fixed to `patient-privacy` | A decision about sharing information, not about treatment |
| `category` | Compulsory | The kind of consent |
| `patient` | Compulsory | Whose record |
| `dateTime` | Compulsory | When the decision was made |
| `performer` | | Who decided: the patient, or the person acting for them |
| `organization` | Compulsory | The organisation that holds the consent |
| `source[x]` | | The signed form, or the electronic record of the decision |
| `policyRule` | | The policy the consent was given under. Until MOH publishes one, send text naming the form or policy used |
| `provision.type` | Compulsory | `permit` or `deny` |
| `provision.period` | | The period the decision covers |
| `provision.actor` | | Who the decision applies to |
| `provision.purpose` | | The purpose of use |

**What it does not say.** It does not say that consent is required before data is sent to the national repository. It does not define consent categories for Malaysia. It does not define how a refusal is enforced.

Example: [Example - Consent to share](Consent-ExampleSharingConsent.html).

## The consent step

In 2.2 the national repository does not require a Consent resource before it accepts a submission. The step below shows where a check will sit once policy requires one. It is the same in all three use cases.

| Step | Who | What happens |
|---|---|---|
| 1 | Facility | Registers the patient. If the facility records a sharing decision, it records it as a MY Core Consent |
| 2 | Sending system | Before it sends a document, result or report to the national repository, checks its own record of the patient's decision, where local policy requires |
| 3 | Sending system | Sends the content as the use case describes |
| 4 | National repository | Stores the content. Before it releases content to another facility or to a PHR application, applies the national policy in force |
| 5 | National repository | Records each release in the audit log |

Step 2 is local. Step 4 is where the national rule will be enforced. Neither changes a message format in 2.2.

## Patient summary

A patient summary is a [Clinical Summary](clinical-summary.html) whose document type is `60591-5`. It carries the three compulsory sections (problems, allergies, medications) and any of the others, and it is not tied to one encounter. It uses the section structure of the International Patient Summary.

2.2 defines the document. It does not define who assembles a patient summary, or when.

## Personal Health Record actor

A personal health record application reads the records of the signed-in patient only, and creates and updates that patient's consent. The [Personal Health Record](CapabilityStatement-MyCorePhrClient.html) capability statement lists what it reads: the patient, clinical summaries, reports, vaccinations, prescriptions and consent.

2.2 defines the role. It does not define how the patient is identified to the repository, how the application is authorised, or which records a patient may see. Those depend on the same policy decisions.

## What is planned

| Item | Depends on |
|---|---|
| Consent categories and a consent policy address | MOH consent policy |
| Whether the repository requires a Consent before release | MOH consent policy |
| Authorisation of PHR applications | National identity and access design |
| Who assembles the patient summary | Design of the national repository |
