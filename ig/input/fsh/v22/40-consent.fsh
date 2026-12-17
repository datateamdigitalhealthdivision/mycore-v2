// MY Core 2.2 — patient consent. PROVISIONAL throughout.
// The rules for consent (who may see what, opt-in or opt-out, who may give it)
// are MOH policy and are not set by this guide. This profile fixes only the
// shape of the record so that systems can exchange one.

Alias: $CS-CONSENT-SCOPE    = http://terminology.hl7.org/CodeSystem/consentscope
Alias: $CS-CONSENT-CATEGORY = http://terminology.hl7.org/CodeSystem/consentcategorycodes

Profile: MyCoreConsent
Parent: Consent
Id: consent-my-core
Title: "MY Core Consent"
Description: "PROVISIONAL. A record that a patient has permitted or refused the sharing of their health information. It records the decision: who decided, when, about whose record, which organisation holds it, and whether sharing is permitted or denied, for which period and for whom. It does not define the consent rules themselves, which are MOH policy. Until MOH publishes a consent policy with its own address, policyRule.text names the form or policy the consent was given under."
* ^version = "2.2.0"
* ^status = #draft
* identifier MS
* status 1..1 MS
* scope 1..1 MS
* scope = $CS-CONSENT-SCOPE#patient-privacy
* category 1..* MS
* patient 1..1 MS
* patient only Reference(MyCorePatient)
* dateTime 1..1 MS
* performer MS
* performer ^short = "Who gave or refused consent: the patient, or the person acting for them."
* organization 1..* MS
* organization only Reference(MyCoreOrganization)
* organization ^short = "The organisation that holds the consent."
* source[x] MS
* source[x] ^short = "The signed form or the electronic record of the decision."
* policy MS
* policyRule MS
* policyRule ^short = "The policy the consent was given under. Until MOH publishes a consent policy, send text naming the form or policy used."
* provision 1..1 MS
* provision.type 1..1 MS
* provision.type ^short = "permit | deny"
* provision.period MS
* provision.actor MS
* provision.actor.role 1..1 MS
* provision.actor.reference 1..1 MS
* provision.purpose MS
