This guide separates the identity of a patient or RelatedPerson from the identity of a practitioner acting for an organization. Identity, authentication, and authorization are related but distinct: an identifier names its subject, authentication establishes control of an authenticator, and an access decision also depends on the applicable role, purpose, consent, and policy.

### Patient and RelatedPerson

The [Golden Patient Identity](golden-identity.html) and [Patient Matching](patient-matching.html) pages describe the patient identity and matching approach, including the use of commercial credential service providers (CSPs). Patient and RelatedPerson users may authenticate through an identity provider; a RelatedPerson's identity alone does not establish their authority to act for a patient. A patient's Golden Identifier is not an organizational identifier or a practitioner's organizational role.

In this guide, **Golden Patient Identifier** is reserved for identifying the patient as the subject of care, treatment, payment, and related records. It is not the name of a practitioner's, RelatedPerson's, or organization's identifier. A patient may also be a user; authentication and the binding to that patient's identifier are separate from the identifier's use for patient matching.

### Practitioner and Organization

The proposed [Practitioner and Organization Identity](practitioner-organization-identity.html) approach uses a State-Endorsed Digital Identity (SEDI) as a practitioner's personal identity anchor, separate professional and organizational role evidence, and the organization's own identifier and credentials. It introduces ACDC and KERI and describes the proposed FHIR mapping, verification considerations, and unresolved design questions.

The proposed **portable practitioner identifier** identifies the same practitioner across participating organizations, including when the practitioner changes employers or practices at several organizations. Separate practitioner-role relationships express the role held at each organization. Whether SEDI assigns that identifier and how its uniqueness and portability are governed remain open.

An organization may be identified by a [Legal Entity Identifier (LEI)](https://www.gleif.org/en/about-lei/what-is-lei), a 20-character identifier issued under the GLEIF system to an eligible legal entity. A verifiable LEI (vLEI) is a credential in the GLEIF ecosystem, not the LEI identifier itself. A vLEI role credential may assert a person's relationship to an organization, but does not make the organization's LEI the person's identifier.

### Representing identifiers and credentials in FHIR

- Place the organization's LEI in `Organization.identifier`; the existing [Organization LEI profile](StructureDefinition-OrganizationLei.html) and [LEI Identifier profile](StructureDefinition-LEI.html) describe current draft artifacts.
- Place a personal identifier on the resource representing the person or practitioner, and an identifier for a role relationship on `PractitionerRole` when appropriate. Link the practitioner and organization using the relevant `PractitionerRole` references.
- Keep each identifier's system, value, and subject distinct. A FHIR identifier or resource reference is not by itself proof of a credential's validity or of authorization.
- The [vLEI extension](StructureDefinition-VLEI.html) carries a credential as an attachment to the LEI Identifier. Its presence does not establish validity; see [LEI and vLEI Profiling](LEI_vLEI_Profiling.html) for verification considerations. This extension does not define the SEDI practitioner credential exchange.

Some existing LEI profiles and examples place an LEI on a person, practitioner, patient, RelatedPerson, or practitioner role. They predate the proposed separation and require review; they should not be read as requiring an organizational LEI to identify an individual, a patient's Golden Identity, or a practitioner role. A person who is also an eligible legal entity is a separate case and does not change the identifier's meaning.

See the [LEI and vLEI Primer](LEI_vLEI_primer.html) for the organizational identity background and the [Use Cases](use-cases.html) for how the two identity tracks relate to healthcare workflows.
