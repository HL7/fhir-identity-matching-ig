The Golden Patient Identity is a concept that represents a unique and consistent identifier for a data subject (such as a patient or client) across different healthcare systems and organizations. It is designed to improve the accuracy of patient matching and identity management in healthcare transactions. The Golden Patient Identity can be used in conjunction with limited demographics to deterministically match an individual, providing a preferred method for matching a patient across different systems. Commercial credential service providers support this patient identity approach; practitioner roles and organization identity are addressed separately in [Practitioner and Organization Identity](practitioner-organization-identity.html).

The Golden Patient Identifier is reserved for identifying a patient as the subject of care, treatment, payment, and related records. It is not an identifier for a practitioner acting in a professional role, a RelatedPerson, or an organization.

- [Golden Patient Identity Design Notes](golden-design-notes.html) 
- [Golden Record Identity Design Brief](golden-record-identity-design-brief.html) 

### Identifier

Patient.identifier

[Golden Record Patient](StructureDefinition-GoldenRecordPatient.html) is a profile of the Patient resource that includes a required identifier element with a specific type for the Golden Patient Identifier. The identifier.type is coded with a value from the IdentifierTypes code system, which includes a code for "golden" to indicate that the identifier is a Golden Patient Identity. The identifier.value is the actual unique identifier for the patient.
- [Golden Record Patient USCore](StructureDefinition-GoldenRecordPatientUSCore.html) is a profile of the US-Core Patient resource that includes a required identifier element with a specific type for the Golden Patient Identifier. 

[Example Patient with Golden Patient Identifier](Patient-GoldenRecordPatientExample.html) is an instance of the Golden Record Patient profile that includes a Golden Patient Identifier in the .identifier element, along with other demographic information such as name and a medical record number (MRN). This example illustrates how the Golden Patient Identity can be represented in a FHIR resource to support identity matching and management in healthcare transactions.

[Example Patient with multiple CSP issued Golden Patient Identifiers](Patient-GoldenRecordPatientMultiCSPExample.html) is an instance of the IDIPatient profile that includes multiple Golden Patient Identifiers issued by different Credential Service Providers (CSPs). This example demonstrates how the Golden Patient Identity can be used to represent a patient with multiple identifiers from different sources, allowing for accurate matching and management of patient identities across different healthcare systems.

### Matching

Sometimes the identifier is not available, and matching must be done on demographics. This IG profiles the FHIR `$match` operation as [$IDI-match](OperationDefinition-IDI-match.html) for cross-organizational matching by authorized, trusted parties. The algorithm that the server uses is not specified.

