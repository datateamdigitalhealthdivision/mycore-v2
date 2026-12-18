// Actor capability statements.
//
// 2.2 changes:
//   * Every server-side actor now declares the search parameters it supports
//     (identifier, patient, category). Before 2.2 none declared any.
//   * The order route is stated: an EMR places a laboratory or imaging order by
//     sending a transaction Bundle (bundle-transaction-my-core) to the national
//     repository. A bare POST of a ServiceRequest is not part of this guide.
//   * New actors for vaccination and the personal health record.
//   * The national repository declares what it accepts and serves for 2.2.

Instance: MyCoreEmrDocumentSource
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Actor — EMR as Summary Document Source"
Description: "An EMR that produces clinical summaries (discharge, transfer, admission, encounter and patient summaries) as FHIR documents."
* url = "https://standards.moh.gov.my/fhir/my-core/CapabilityStatement/emr-document-source"
* version = "2.2.0"
* name = "MyCoreEmrDocumentSource"
* status = #draft
* date = "2026-12-17"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #client
* rest.documentation = "Submits a document Bundle containing a MY Core Clinical Summary to the national repository."
* rest.resource[0].type = #Bundle
* rest.resource[0].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/bundle-document-my-core"
* rest.resource[0].interaction[0].code = #create

Instance: MyCoreEmrOrderPlacer
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Actor — EMR as Order Placer"
Description: "An EMR that places laboratory and imaging orders and, from 2.2, prescriptions."
* url = "https://standards.moh.gov.my/fhir/my-core/CapabilityStatement/emr-order-placer"
* version = "2.2.0"
* name = "MyCoreEmrOrderPlacer"
* status = #draft
* date = "2026-12-17"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #client
* rest.documentation = "Places an order by sending a transaction Bundle (bundle-transaction-my-core) to the national repository. The Bundle carries the ServiceRequest, or the MedicationRequest, and the resources it references. Reads the order back by identifier."
* rest.interaction[0].code = #transaction
* rest.resource[0].type = #Bundle
* rest.resource[0].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/bundle-transaction-my-core"
* rest.resource[0].interaction[0].code = #create
* rest.resource[1].type = #ServiceRequest
* rest.resource[1].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/servicerequest-lab-my-core"
* rest.resource[1].supportedProfile[1] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/servicerequest-imaging-my-core"
* rest.resource[1].interaction[0].code = #read
* rest.resource[1].interaction[1].code = #search-type
* rest.resource[1].searchParam[0].name = "identifier"
* rest.resource[1].searchParam[0].type = #token
* rest.resource[1].searchParam[1].name = "patient"
* rest.resource[1].searchParam[1].type = #reference
* rest.resource[1].searchParam[2].name = "category"
* rest.resource[1].searchParam[2].type = #token
* rest.resource[2].type = #MedicationRequest
* rest.resource[2].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/medicationrequest-my-core"
* rest.resource[2].interaction[0].code = #read
* rest.resource[2].interaction[1].code = #search-type
* rest.resource[2].searchParam[0].name = "identifier"
* rest.resource[2].searchParam[0].type = #token
* rest.resource[2].searchParam[1].name = "patient"
* rest.resource[2].searchParam[1].type = #reference

Instance: MyCoreLisResultProducer
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Actor — LIS as Result Producer"
Description: "A laboratory information system that returns results against a placed order."
* url = "https://standards.moh.gov.my/fhir/my-core/CapabilityStatement/lis-result-producer"
* version = "2.2.0"
* name = "MyCoreLisResultProducer"
* status = #draft
* date = "2026-12-17"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #server
* rest.documentation = "Receives laboratory orders from the national repository and serves the report and its results."
* rest.resource[0].type = #ServiceRequest
* rest.resource[0].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/servicerequest-lab-my-core"
* rest.resource[0].interaction[0].code = #read
* rest.resource[0].interaction[1].code = #search-type
* rest.resource[0].searchParam[0].name = "identifier"
* rest.resource[0].searchParam[0].type = #token
* rest.resource[0].searchParam[1].name = "patient"
* rest.resource[0].searchParam[1].type = #reference
* rest.resource[0].searchParam[2].name = "category"
* rest.resource[0].searchParam[2].type = #token
* rest.resource[1].type = #DiagnosticReport
* rest.resource[1].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/diagnosticreport-lab-my-core"
* rest.resource[1].interaction[0].code = #read
* rest.resource[1].interaction[1].code = #search-type
* rest.resource[1].searchParam[0].name = "identifier"
* rest.resource[1].searchParam[0].type = #token
* rest.resource[1].searchParam[1].name = "patient"
* rest.resource[1].searchParam[1].type = #reference
* rest.resource[1].searchParam[2].name = "category"
* rest.resource[1].searchParam[2].type = #token
* rest.resource[2].type = #Observation
* rest.resource[2].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/observation-lab-my-core"
* rest.resource[2].interaction[0].code = #read
* rest.resource[2].interaction[1].code = #search-type
* rest.resource[2].searchParam[0].name = "patient"
* rest.resource[2].searchParam[0].type = #reference
* rest.resource[2].searchParam[1].name = "category"
* rest.resource[2].searchParam[1].type = #token

Instance: MyCoreRisWorkflowManager
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Actor — RIS as Workflow Manager"
Description: "A radiology information system that manages imaging order state and publishes reports."
* url = "https://standards.moh.gov.my/fhir/my-core/CapabilityStatement/ris-workflow-manager"
* version = "2.2.0"
* name = "MyCoreRisWorkflowManager"
* status = #draft
* date = "2026-12-17"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #server
* rest.documentation = "Receives imaging orders from the national repository, issues the accession number under the DICOM Data Standard, and serves order state and the report."
* rest.resource[0].type = #ServiceRequest
* rest.resource[0].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/servicerequest-imaging-my-core"
* rest.resource[0].interaction[0].code = #read
* rest.resource[0].interaction[1].code = #search-type
* rest.resource[0].searchParam[0].name = "identifier"
* rest.resource[0].searchParam[0].type = #token
* rest.resource[0].searchParam[1].name = "patient"
* rest.resource[0].searchParam[1].type = #reference
* rest.resource[0].searchParam[2].name = "category"
* rest.resource[0].searchParam[2].type = #token
* rest.resource[1].type = #Task
* rest.resource[1].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/task-imaging-my-core"
* rest.resource[1].interaction[0].code = #read
* rest.resource[1].interaction[1].code = #search-type
* rest.resource[1].searchParam[0].name = "identifier"
* rest.resource[1].searchParam[0].type = #token
* rest.resource[1].searchParam[1].name = "patient"
* rest.resource[1].searchParam[1].type = #reference
* rest.resource[2].type = #DiagnosticReport
* rest.resource[2].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/diagnosticreport-imaging-my-core"
* rest.resource[2].interaction[0].code = #read
* rest.resource[2].interaction[1].code = #search-type
* rest.resource[2].searchParam[0].name = "identifier"
* rest.resource[2].searchParam[0].type = #token
* rest.resource[2].searchParam[1].name = "patient"
* rest.resource[2].searchParam[1].type = #reference
* rest.resource[2].searchParam[2].name = "category"
* rest.resource[2].searchParam[2].type = #token

Instance: MyCorePacsMetadataPublisher
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Actor — PACS or VNA as Metadata Publisher"
Description: "Publishes ImagingStudy metadata and the DICOMweb endpoint through which images are retrieved."
* url = "https://standards.moh.gov.my/fhir/my-core/CapabilityStatement/pacs-metadata-publisher"
* version = "2.2.0"
* name = "MyCorePacsMetadataPublisher"
* status = #draft
* date = "2026-12-17"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #server
* rest.resource[0].type = #ImagingStudy
* rest.resource[0].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/imagingstudy-my-core"
* rest.resource[0].interaction[0].code = #read
* rest.resource[0].interaction[1].code = #search-type
* rest.resource[0].searchParam[0].name = "identifier"
* rest.resource[0].searchParam[0].type = #token
* rest.resource[0].searchParam[1].name = "patient"
* rest.resource[0].searchParam[1].type = #reference
* rest.resource[1].type = #Endpoint
* rest.resource[1].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/endpoint-dicomweb-my-core"
* rest.resource[1].interaction[0].code = #read
* rest.resource[1].interaction[1].code = #search-type
* rest.resource[1].searchParam[0].name = "identifier"
* rest.resource[1].searchParam[0].type = #token

Instance: MyCoreVaccinationSource
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Actor — Vaccination Record Source"
Description: "A system that records vaccinations: an EMR, a clinic system or an immunisation registry."
* url = "https://standards.moh.gov.my/fhir/my-core/CapabilityStatement/vaccination-source"
* version = "2.2.0"
* name = "MyCoreVaccinationSource"
* status = #draft
* date = "2026-12-17"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #client
* rest.documentation = "Sends vaccination records to the national repository, inside a clinical summary document or a transaction Bundle. A vaccination that must back an international certificate is sent on the MY Core ICVP Vaccination profile."
* rest.interaction[0].code = #transaction
* rest.resource[0].type = #Immunization
* rest.resource[0].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/immunization-my-core"
* rest.resource[0].supportedProfile[1] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/immunization-icvp-my-core"
* rest.resource[0].interaction[0].code = #read
* rest.resource[0].interaction[1].code = #search-type
* rest.resource[0].searchParam[0].name = "identifier"
* rest.resource[0].searchParam[0].type = #token
* rest.resource[0].searchParam[1].name = "patient"
* rest.resource[0].searchParam[1].type = #reference
* rest.resource[0].searchParam[2].name = "date"
* rest.resource[0].searchParam[2].type = #date

Instance: MyCorePhrClient
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Actor — Personal Health Record"
Description: "PROVISIONAL. A personal health record application through which a patient sees their own records and records consent. MySejahtera is the national application in this role."
* url = "https://standards.moh.gov.my/fhir/my-core/CapabilityStatement/phr-client"
* version = "2.2.0"
* name = "MyCorePhrClient"
* status = #draft
* date = "2026-12-17"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #client
* rest.documentation = "Reads the records of the signed-in patient only, and creates and updates the consent of that patient. What a patient may see and how consent is applied are MOH policy and are not set by this capability statement."
* rest.resource[0].type = #Patient
* rest.resource[0].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/patient-my-core"
* rest.resource[0].interaction[0].code = #read
* rest.resource[0].interaction[1].code = #search-type
* rest.resource[0].searchParam[0].name = "identifier"
* rest.resource[0].searchParam[0].type = #token
* rest.resource[1].type = #Composition
* rest.resource[1].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/composition-adt-my-core"
* rest.resource[1].interaction[0].code = #read
* rest.resource[1].interaction[1].code = #search-type
* rest.resource[1].searchParam[0].name = "patient"
* rest.resource[1].searchParam[0].type = #reference
* rest.resource[1].searchParam[1].name = "type"
* rest.resource[1].searchParam[1].type = #token
* rest.resource[1].searchParam[2].name = "date"
* rest.resource[1].searchParam[2].type = #date
* rest.resource[2].type = #DiagnosticReport
* rest.resource[2].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/diagnosticreport-lab-my-core"
* rest.resource[2].supportedProfile[1] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/diagnosticreport-imaging-my-core"
* rest.resource[2].interaction[0].code = #read
* rest.resource[2].interaction[1].code = #search-type
* rest.resource[2].searchParam[0].name = "patient"
* rest.resource[2].searchParam[0].type = #reference
* rest.resource[2].searchParam[1].name = "category"
* rest.resource[2].searchParam[1].type = #token
* rest.resource[3].type = #Immunization
* rest.resource[3].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/immunization-my-core"
* rest.resource[3].supportedProfile[1] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/immunization-icvp-my-core"
* rest.resource[3].interaction[0].code = #read
* rest.resource[3].interaction[1].code = #search-type
* rest.resource[3].searchParam[0].name = "patient"
* rest.resource[3].searchParam[0].type = #reference
* rest.resource[3].searchParam[1].name = "date"
* rest.resource[3].searchParam[1].type = #date
* rest.resource[4].type = #MedicationRequest
* rest.resource[4].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/medicationrequest-my-core"
* rest.resource[4].interaction[0].code = #read
* rest.resource[4].interaction[1].code = #search-type
* rest.resource[4].searchParam[0].name = "patient"
* rest.resource[4].searchParam[0].type = #reference
* rest.resource[5].type = #Consent
* rest.resource[5].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/consent-my-core"
* rest.resource[5].interaction[0].code = #create
* rest.resource[5].interaction[1].code = #read
* rest.resource[5].interaction[2].code = #update
* rest.resource[5].interaction[3].code = #search-type
* rest.resource[5].searchParam[0].name = "patient"
* rest.resource[5].searchParam[0].type = #reference
* rest.resource[5].searchParam[1].name = "status"
* rest.resource[5].searchParam[1].type = #token

Instance: MyCoreNationalRepository
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Actor — MyEHR National Repository"
Description: "Receives and validates content for every use case in this guide and serves it back by patient."
* url = "https://standards.moh.gov.my/fhir/my-core/CapabilityStatement/national-repository"
* version = "2.2.0"
* name = "MyCoreNationalRepository"
* status = #draft
* date = "2026-12-17"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #server
* rest.documentation = "Accepts document Bundles and transaction Bundles, routes orders to the performing system, and exposes patient-centric search. Consent support is PROVISIONAL."
* rest.interaction[0].code = #transaction
* rest.resource[0].type = #Bundle
* rest.resource[0].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/bundle-document-my-core"
* rest.resource[0].supportedProfile[1] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/bundle-transaction-my-core"
* rest.resource[0].interaction[0].code = #create
* rest.resource[0].interaction[1].code = #read
* rest.resource[0].interaction[2].code = #search-type
* rest.resource[0].searchParam[0].name = "identifier"
* rest.resource[0].searchParam[0].type = #token
* rest.resource[1].type = #Patient
* rest.resource[1].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/patient-my-core"
* rest.resource[1].interaction[0].code = #read
* rest.resource[1].interaction[1].code = #search-type
* rest.resource[1].searchParam[0].name = "identifier"
* rest.resource[1].searchParam[0].type = #token
* rest.resource[2].type = #Composition
* rest.resource[2].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/composition-adt-my-core"
* rest.resource[2].interaction[0].code = #read
* rest.resource[2].interaction[1].code = #search-type
* rest.resource[2].searchParam[0].name = "identifier"
* rest.resource[2].searchParam[0].type = #token
* rest.resource[2].searchParam[1].name = "patient"
* rest.resource[2].searchParam[1].type = #reference
* rest.resource[2].searchParam[2].name = "type"
* rest.resource[2].searchParam[2].type = #token
* rest.resource[2].searchParam[3].name = "date"
* rest.resource[2].searchParam[3].type = #date
* rest.resource[3].type = #ServiceRequest
* rest.resource[3].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/servicerequest-lab-my-core"
* rest.resource[3].supportedProfile[1] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/servicerequest-imaging-my-core"
* rest.resource[3].interaction[0].code = #read
* rest.resource[3].interaction[1].code = #search-type
* rest.resource[3].searchParam[0].name = "identifier"
* rest.resource[3].searchParam[0].type = #token
* rest.resource[3].searchParam[1].name = "patient"
* rest.resource[3].searchParam[1].type = #reference
* rest.resource[3].searchParam[2].name = "category"
* rest.resource[3].searchParam[2].type = #token
* rest.resource[4].type = #DiagnosticReport
* rest.resource[4].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/diagnosticreport-lab-my-core"
* rest.resource[4].supportedProfile[1] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/diagnosticreport-imaging-my-core"
* rest.resource[4].interaction[0].code = #read
* rest.resource[4].interaction[1].code = #search-type
* rest.resource[4].searchParam[0].name = "identifier"
* rest.resource[4].searchParam[0].type = #token
* rest.resource[4].searchParam[1].name = "patient"
* rest.resource[4].searchParam[1].type = #reference
* rest.resource[4].searchParam[2].name = "category"
* rest.resource[4].searchParam[2].type = #token
* rest.resource[5].type = #Observation
* rest.resource[5].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/observation-lab-my-core"
* rest.resource[5].interaction[0].code = #read
* rest.resource[5].interaction[1].code = #search-type
* rest.resource[5].searchParam[0].name = "patient"
* rest.resource[5].searchParam[0].type = #reference
* rest.resource[5].searchParam[1].name = "category"
* rest.resource[5].searchParam[1].type = #token
* rest.resource[6].type = #ImagingStudy
* rest.resource[6].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/imagingstudy-my-core"
* rest.resource[6].interaction[0].code = #read
* rest.resource[6].interaction[1].code = #search-type
* rest.resource[6].searchParam[0].name = "identifier"
* rest.resource[6].searchParam[0].type = #token
* rest.resource[6].searchParam[1].name = "patient"
* rest.resource[6].searchParam[1].type = #reference
* rest.resource[7].type = #MedicationRequest
* rest.resource[7].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/medicationrequest-my-core"
* rest.resource[7].interaction[0].code = #read
* rest.resource[7].interaction[1].code = #search-type
* rest.resource[7].searchParam[0].name = "identifier"
* rest.resource[7].searchParam[0].type = #token
* rest.resource[7].searchParam[1].name = "patient"
* rest.resource[7].searchParam[1].type = #reference
* rest.resource[8].type = #Immunization
* rest.resource[8].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/immunization-my-core"
* rest.resource[8].supportedProfile[1] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/immunization-icvp-my-core"
* rest.resource[8].interaction[0].code = #read
* rest.resource[8].interaction[1].code = #search-type
* rest.resource[8].searchParam[0].name = "identifier"
* rest.resource[8].searchParam[0].type = #token
* rest.resource[8].searchParam[1].name = "patient"
* rest.resource[8].searchParam[1].type = #reference
* rest.resource[8].searchParam[2].name = "date"
* rest.resource[8].searchParam[2].type = #date
* rest.resource[9].type = #Consent
* rest.resource[9].supportedProfile[0] = "https://standards.moh.gov.my/fhir/my-core/StructureDefinition/consent-my-core"
* rest.resource[9].interaction[0].code = #create
* rest.resource[9].interaction[1].code = #read
* rest.resource[9].interaction[2].code = #update
* rest.resource[9].interaction[3].code = #search-type
* rest.resource[9].searchParam[0].name = "patient"
* rest.resource[9].searchParam[0].type = #reference
* rest.resource[9].searchParam[1].name = "status"
* rest.resource[9].searchParam[1].type = #token
