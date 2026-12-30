These terms are defined for the identity and patient-matching workflows in this guide. A person's identity, an organizational role, and authorization to access information are distinct.

### Identity and assurance

**Authentication**: Establishing that a claimant controls an authenticator associated with an identity. Authentication alone does not establish authority to access a patient's information.

**Authenticator Assurance Level (AAL)**: A measure of confidence that a claimant controls an authenticator associated with their account. See [NIST SP 800-63B](https://pages.nist.gov/800-63-3/sp800-63b.html).

**Authorization**: A decision about whether an authenticated or otherwise identified actor may perform a particular action, considering applicable policy, consent, and role or delegation evidence.

**Credential**: Evidence that may bind an identifier, authenticator, or claims to a subject. In this guide, credentials include authentication credentials and verifiable credentials; the evidence must be evaluated for its intended purpose.

**Credential Service Provider (CSP)**: An entity that identity-proofs individuals and issues or registers authenticators and credentials. In the patient workflows, a CSP may also supply identity assertions and patient identifiers.

**Identity assurance level (IAL)**: A measure of confidence that an applicant's claimed identity has been established through identity proofing. It is distinct from authentication assurance. See [NIST SP 800-63A](https://pages.nist.gov/800-63-3/sp800-63a.html).

**Identity assertion**: A statement about an individual's identity, potentially including identifiers, attributes, and assurance information, made by an issuer for a relying party. An assertion must be evaluated in its intended context.

**Identity proofing**: The process of collecting and evaluating evidence to establish an applicant's claimed identity.

**Identity provider (IdP)**: A service that authenticates a user and provides identity information or assertions to a relying party. An IdP and a CSP may be the same organization.

**IDI identity assurance level (IDIAL)**: An identity assurance level defined by this guide for its identity-proofing requirements. IDIAL levels that differ from NIST IAL levels are not interchangeable with them.

**Relying party (RP)**: An entity that receives and evaluates identity or credential evidence for a particular purpose, using its applicable trust and authorization policies.

**Trust framework**: The policies and agreements that define which issuers, credentials, assurance levels, verification methods, and other conditions a participant accepts.

### Patient identity and matching

**Golden Patient Identifier** (also called a Golden Identifier or Golden Record Identifier): An identifier used for the patient as the subject of treatment, payment, and related records across organizations. It is distinct from a login, a practitioner's personal identifier, an organizational role, and an organization identifier. See [Golden Identity](golden-identity.html).

**Golden Patient Identity**: The patient identity represented by the Golden Patient Identifier and its associated identity information. A patient may also be an authenticated user, but user authentication and patient matching are separate.

**Identifier system**: The namespace that gives an identifier value its meaning and distinguishes it from values assigned in other namespaces. In FHIR, an identifier is normally interpreted using both its `system` and `value`.

**Match client**: A system that submits patient information to a match service to find records that may refer to the same patient.

**Match service**: A system that evaluates submitted patient information against available records and returns matching candidates under its matching rules.

**Patient matching**: Determining whether records within or across organizations refer to the same patient. Matching may use a recognized Golden Patient Identifier or other attributes; matching rules and confidence depend on the service.

**Patient-mediated access**: A workflow in which a patient or authorized representative directs or authorizes a third party, such as an application, to access the patient's information.

**RelatedPerson**: A person associated with a patient, such as a caregiver or family member. Verifying the person's identity does not by itself establish the relationship or authority to act for the patient.

**`$IDI-match`**: This guide's constrained FHIR patient matching operation for exchange among authorized, trusted parties. See [Patient Matching](patient-matching.html).

### Practitioner and organization identity

**Authentic Chained Data Containers (ACDC)**: A credential format for expressing verifiable claims and relationships among credentials. It is considered for the proposed practitioner and organizational credential approach.

**Autonomic Identifier (AID)**: A KERI identifier whose associated key event information supports verification of key state and control. The identifier alone does not establish the real-world identity of its controller.

**Engagement Context Role (ECR) credential**: A vLEI role credential describing a person's role in a particular engagement context with a legal entity. Its suitability for practitioner workflows remains under discussion.

**Global Legal Entity Identifier Foundation (GLEIF)**: The organization that supports the Global LEI System and acts as the root of trust for the vLEI ecosystem.

**KERI (Key Event Receipt Infrastructure)**: A framework for identifiers and key event logs that supports verification of key state and control. It does not by itself establish a person's identity or credential status.

**Key Event Log (KEL)**: A record of key events associated with a KERI identifier, used to evaluate its key state. It is not a substitute for checking credential or license status.

**Legal Entity Identifier (LEI)**: A 20-character identifier for an eligible legal entity. An organization's LEI identifies the organization, not a practitioner or a patient's Golden Patient Identifier.

**Official Organizational Role (OOR) credential**: A vLEI role credential associating a person with a legal entity in an official organizational role.

**Out-of-Band Introduction (OOBI)**: Information that can help a verifier discover KERI verification material. An OOBI is not proof that a credential is valid.

**Portable practitioner identifier**: This guide's term for a proposed persistent personal identifier intended to identify the same practitioner across participating organizations. SEDI is the proposed anchor; issuance, uniqueness, recovery, and acceptance remain to be determined. It identifies the person, not a role or organization.

**PractitionerRole**: The FHIR resource relating a practitioner to an organization in a role, potentially including specialty and period. The resource alone does not prove that a role credential is current or authorize a request.

**Qualified vLEI Issuer (QVI)**: An entity qualified by GLEIF to issue vLEI credentials under the vLEI ecosystem's governance framework.

**Role credential**: Evidence asserting an individual's role or delegated authority in an organization. It is separate from personal identity and professional licensure and does not by itself authorize a request.

**State-Endorsed Digital Identity (SEDI)**: A state-endorsed personal digital identity discussed as a possible anchor for practitioner identity. The applicable specification, identifier representation, and governance are not yet established by this guide.

**Verifiable credential**: An issuer's claims presented in a form a verifier can evaluate for integrity, issuer, subject, and applicable status. Verification and acceptance depend on the relevant trust framework.

**Verifiable Legal Entity Identifier (vLEI)**: A verifiable credential in the GLEIF ecosystem that carries assertions about a legal entity or an associated role. It is distinct from the LEI identifier; its presence alone does not prove validity or grant access. See the [LEI and vLEI Primer](LEI_vLEI_primer.html).

### Identity and access tokens

**Access token**: A token used to access a protected resource under the applicable authorization policy. It is distinct from an identity assertion.

**OpenID Connect (OIDC) ID token**: A token containing an identity assertion about an authenticated subject for a client. In the patient workflows, it may also carry identity-proofing claims; it is not an OAuth access token.

**Verifiable Presentation (VP) token**: A token that carries one or more verifiable presentations in an OpenID for Verifiable Presentations flow. It is distinct from an OIDC ID token and an OAuth access token.

See the [OAuth Token Type Cross Reference](oauth-token-type-cross-reference.html) for the token profiles discussed in this guide.
