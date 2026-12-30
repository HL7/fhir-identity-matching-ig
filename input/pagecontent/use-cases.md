This section provides a high level overview of identity workflows outlined in this IG. These are distinct identity contexts; a person may participate in both.


<img src="identity-venn.svg" alt="Patient overlaps Related Person and extends outside digital identity; Golden Patient is within Patient and digital identity and overlaps Related Person. PractitionerRole overlaps Practitioner and Organization." width="640" style="max-width: 80%; height: auto;"/>


| Use-Case | Description | Interop Solution | Identity Container | Assurance Solution |
| ---------- | ------------- | ------------------- | ----------------- | ----------------- |
| Golden Patient Identity | A high assurance identity for a patient that serves as the foundation for accurate record matching and access control. The unique identifier assigned to this Identity is used to link patient records across different systems and organizations. There is a profile on Patient.identifier for the purpose of holding the unique identifier, so that it can be consistently referenced across systems and compared. | OAuth | OIDC ID Token | TBD |
| Patient Record Matching | Finding a Golden Patient Identity when the Patient can't provide their Identity Verification (e.g. unconscious, not yet verified, etc). | FHIR Operation | Patient | IDI-Match |
| Patient and RelatedPerson User Identity | A commercial CSP verifies and authenticates a patient or related person as a user; authorization and any representative relationship are evaluated separately. | OAuth / OpenID Connect | OIDC ID Token | CSP identity assurance |
| Practitioner acting for an organization | A clinician, payer professional, or other practitioner acts in a specific role for a specific organization. A SEDI-anchored personal identity, professional credentials when applicable, and an organizational role are separate evidence. | Credential presentation and transaction integration under discussion | SEDI / ACDC credentials; FHIR Practitioner and PractitionerRole | Issuer trust and verification policy under discussion |
| Health System or Payer Organization Identity | Identify and verify the organization independently of the person acting for it. | FAST Security integration under discussion | Organization identifier, potentially LEI / vLEI | Organizational credential verification |
{: .grid}

## Breakdown to use-cases

Golden Patient Identity and User Identity are the two main categories of identity management covered in this IG. The Golden Patient Identifier identifies the patient as the subject of care, treatment, payment, and related data across healthcare systems; it is not a practitioner, RelatedPerson, or organization identifier. User Identity concerns authentication of patients, clinicians, and other authorized agents such as relatives or caregivers. Where a Golden Patient Identity can be used, it must be used. When the Golden Patient Identity can be used there is no fuzzy matching, and there is less reliance on demographic information for identity. This does not eliminate the need to in-person confirm the patient's identity when necessary (e.g., during a treatment to assure safety). A patient acting as a user may be linked to their patient identity, but user authentication and patient matching are distinct.

Patient and RelatedPerson users follow the [commercial CSP identity and login approach](#patient-and-related-persons) described below. Clinical and payer practitioners acting for organizations follow the separate proposed [Practitioner and Organization Identity](#practitioner-and-organization) approach. A person may participate in many contexts. Organization Identity are used by organizations to uniquely identify themselves and establish trust in interactions with other entities, such as healthcare systems, payers, and regulatory bodies. This ensures accurate access control, record management, and claims processing.

Human and Organization Actors:

- **Patient / Client**: The individual seeking healthcare services or accessing their own medical records.
- **Related Person**: An individual who has a personal relationship with the patient, such as a family member or caregiver, and may act on behalf of the patient in certain healthcare contexts.
- **Healthcare System**: The organization providing healthcare services and managing patient interactions, including the use of Golden Patient Identifiers for record matching and user identities for access.
- **Clinical Practitioner**: The healthcare professional providing care to the patient and accessing their medical records for clinical decision-making. Practitioners include clinical, and other healthcare users.
- **Payer Organization**: The organization responsible for managing healthcare claims, authorizations, and other payer-related activities for the patient.
- **Payer Practitioner**: The healthcare professional associated with a payer organization, responsible for managing claims, authorizations, and other payer-related activities for the patient.

Technical Actors:

- **Credential Service Provider** (**CSP**): The entity responsible for verifying the patient's identity and issuing a Digital Identifier. The CSP may use various identity assurance methods, such as document verification. The CSP may use various authentication methods, such as biometric verification, to ensure the accuracy of the identity verification process.
- **IDP Service** (**IDP**): A service that verifies or authenticates an individual.
- **Authorization Server** (**AS**): The system responsible for making authorization decisions based on the User Identity tokens provided by the CSP. The Authorization Server may use role-based access control (RBAC) or attribute-based access control (ABAC) to determine the appropriate level of access for each user. The Authorization Server may also provide Consent enforcement (see FAST Consent Management)
- **Relying Party** (**RP**): The healthcare system or application that relies on the User Identity tokens provided by the CSP for authentication and authorization. The RP may use the tokens to grant access to specific resources or perform actions on behalf of the user.
- **Requesting Party** (**RQ**): The entity requesting access to a patient's medical records or other healthcare resources. The RQ is a system that may be used by a practitioner, patient, or other authorized agent. .
- **Match Client**: The system responsible for requesting a match given some demographics information.
- **Match Service**: The system responsible for performing the matching of patient records based on the provided demographics information. The Match Service may use probabilistic matching algorithms to determine the likelihood of a match and return the results to the Match Client.

## Patient and Related persons

The following are illustrative of the prime interactions between the Technical Actors in the patient identity workflows; they do not prescribe the practitioner credential exchange:

The RQ is accessing the RP, the RP redirects (OAuth) to the AS, the AS redirects to the CSP for authentication, the CSP returns a token to the AS, the AS returns a token to the RP, and the RP returns a token to the RQ. The RQ then uses the token to access resources on behalf of the patient.

```mermaid
graph LR
    RQ["Requesting Party<br/>(RQ)"]
    RP["Relying Party<br/>(RP)"]
    AS["Authorization<br/>Server (AS)"]
    CSP["Credential Service<br/>Provider (CSP)"]
    
    RQ <--> RP
    RP <--> AS
    AS <--> CSP
```

The Match Client does not have a verifiable Golden Patient Identifier, so uses Match Service to find the Patient's Golden Patient Identifier. The Match Service does not result in a high assurance match, meaning that the Match Client must either take on the risk of an incorrect match or further verify the patient's identity through additional means before granting access to sensitive healthcare resources.

```mermaid
graph LR
    MatchClient["Match Client"]
    MatchService["Match Service"]
    
    MatchClient <--> MatchService
```

The relationship between the Patient, Related Person, and the Golden Patient Identity is illustrated in the diagram below.

```mermaid
flowchart LR
    CSP["Commercial CSP / IdP"]
    Patient["Patient"]
    Golden["Golden Patient Identity"]
    Related["RelatedPerson"]

    CSP -. "proofing and sign-in" .-> Related
    CSP -. "proofing and user sign-in" .-> Patient
    CSP -->|issues identifier| Golden
    Patient -->|should have| Golden
    Related -->|relates to| Patient

    style CSP fill:#ffffff,stroke:#4f79a6
    style Patient fill:#eaf1fa,stroke:#4f79a6
    style Golden fill:#fff4cc,stroke:#9e7616
    style Related fill:#e8f5e9,stroke:#51835b
```

Patients (Clients) present in multiple ways. They can be users, accessing their own data or setting up appointments; they are also the subjects of care and thus the subjects of data. The [Golden Patient Identity](golden-identity.html) is the key identifier used to accurately link and manage their healthcare information across different systems and organizations.

### Patient presents with a Golden Patient Identity

When a patient presents with a [Golden Patient Identity](golden-identity.html), the healthcare system can use this identifier to accurately find the patient across different systems and organizations. The Golden Patient Identity allows for seamless access to the patient's medical records, ensuring that the correct information is retrieved and used for clinical decision-making. The Golden Patient Identity includes current and accurate demographics and other attributes. The Golden Patient Identity has been identity assurance proofed.

This workflow the Patient is not a user (see next use-case), but is the subject of healthcare workflows such as treatment, payment, or other healthcare services. The Golden Patient Identity is used to find the patient in the healthcare system, and the healthcare system may use the Golden Patient Identity to retrieve the patient's medical records, update their information, or perform other actions related to their care.

The Golden Patient Identifier is used to link all of the patient's medical records across different healthcare systems and organizations, ensuring that the patient's medical history is accurately maintained and accessible; Thus **"Golden" Patient Identifier**. The healthcare system may also use the Golden Patient Identity to facilitate communication and coordination of care among different providers involved in the patient's treatment. The Golden Patient Identity is also used to support patient privacy consent, patient preferences, and other patient-centered workflows that require accurate identification of the patient.

### Patient presents as a User

When a patient presents as a User, they may be accessing their own medical records or interacting with the healthcare system through a patient portal or other digital platform. The CSP authenticates the user and provides identity tokens (i.e., OpenID Connect) to support authorization workflows at the healthcare system. The authenticated user can be linked to the patient's Golden Patient Identifier for matching the patient as the subject of the records. The User Identity token includes current and accurate demographics and other attributes. The User Identity has been identity assurance proofed, and authenticated to the level of assurance required by the healthcare system.

The Patient is a user of the healthcare system, and the User Identity is used to access their own medical records, update their information, or perform other actions related to their care. For example: setup appointments, request prescription refills, update Consent provisions, review lab results, and communicate with their healthcare providers.

### Patient presents without a Golden Patient Identity

There are two scenarios when a patient presents without a Golden Patient Identity depending on the urgency of the situation. Ultimately the Patient will need to obtain a Golden Patient Identity to ensure accurate matching and access to their medical records in the future, but the immediate healthcare need will be accomplished with the available demographic information. The [Patient Matching](patient-matching.html) process is used to link the patient to existing records based on the available demographic information.

#### Patient is not able to get a Golden Patient Identifier at this time

Such as when the patient is not healthy in an urgent or emergent setting.

When a patient presents without a Golden Patient Identity, the healthcare system must rely on other demographic information to match the patient. This may include name, date of birth, address, and other identifying information. The system may use probabilistic matching algorithms to determine the likelihood of a match based on the available information. In cases where a match cannot be confidently established, the system may prompt for additional information or verification from the patient or their authorized representative.

The Match Client can ask for only certain matches, or only the best ONE match be returned, or all matches.

A matched Patient may indicate the Golden Patient Identifier to be used, if one has been assigned.

#### Patient is asked to get a Golden Patient Identifier

In this case the Patient has not been issued a Golden Patient Identifier, so is assisted with obtaining one. The verification process is handled by the Credential Service Provider (CSP) which is outside the scope of this IG. The CSP will verify the patient's identity and issue a Golden Patient Identifier, which can then be used for future interactions with the healthcare system.

The CSP will interact with the Data custodians to align the new Golden Patient Identifier with the existing patient records, ensuring that the patient's medical history is accurately linked to their new identifier. This process may involve matching demographic information, such as name, date of birth, and address, to ensure that the correct records are associated with the new Golden Patient Identifier.

CSP -> Match Service -> Data Custodian

### Maintenance of Golden Patient Identifier

over time Patients change their demographics, such as name, address, and phone number. The healthcare system must ensure that the Golden Patient Identifier associated details are updated to reflect these changes, so that the patient's medical records remain accurate and accessible. The CSP may provide a process for patients to update their demographics information, which will then be used to update the Golden Patient Identifier in the healthcare system. Relying Parties may also have a process for updating the Golden Patient Identifier associated details, which will then be used to update the Golden Patient Identifier in the healthcare system. The healthcare system may also have a process for verifying and validating the updated information to ensure that it is accurate and complete.

A specific example is when two Golden Patient Identifiers are found to be associated with the same patient. The healthcare system must have a process for merging the two Golden Patient Identifiers into a single identifier, ensuring that all of the patient's medical records are accurately linked to the correct identifier. This may involve verifying the patient's identity and demographics information, as well as reviewing the medical records associated with each identifier to ensure that they are accurate and complete. This process might not be automated due to the sensitive nature of changing medical records and identities that had previously been used as high assurance identities.

### Patient Resource Locator

Match Client may have a Golden Patient Identifier or may only have demographics information. The Match Client wants to know where (i.e. Organizations) the patient has records. The Match Client will use the Golden Patient Identifier or demographics information to request a list of organizations where the patient has records. The Match Service will return a list of organizations where the patient has records

Alternately, the Match Service may return the list of organizations along with any relevant metadata about the records, such as the type of record, date of service, and other relevant information. TODO: This is a new feature not previously supported by the IDI-Match Operation.

### Related Person

Related Person Identity refers to the high assurance identity of individuals who have a significant relationship with a patient, such as family members, caregivers, or legal guardians. Verifying the identity of Related Persons ensures that they can appropriately access and manage the patient's health information and participate in care decisions. The identity verification process may involve validating personal information, legal documentation, and other relevant credentials to establish the Related Person's authenticity and trustworthiness.

The use-cases for Related Person are only as a user. Thus user identity assurance and user identity authentication are expected using the patient/consumer identity-provider approach. Authentication of the Related Person does not itself establish their relationship to the patient or their authority to access the patient's data. The role between a related person and the patient is defined in the FHIR RelatedPerson resource. The authorization that the Related Person has is outside the scope of this IG, but may be managed in a Consent.

## Practitioner and Organization

Practitioner and Organization Identity refers to the high assurance identities of both individual healthcare practitioners and the organizations they are affiliated with. This includes verifying the practitioner's personal identity, professional credentials, and the organization's legal and operational credentials. The relationship between the practitioner and the organization is typically represented using the FHIR `PractitionerRole` resource, which captures the practitioner's role, responsibilities, and delegated authority within the organization. Ensuring accurate identification and verification of both parties is essential for maintaining data integrity, security, and compliance within the healthcare ecosystem.

```mermaid
flowchart LR
    SEDI["SEDI authority / provider"]
    Practitioner["Practitioner"]
    Role["PractitionerRole"]
    Organization["Organization"]
    LOU["LEI issuer (LOU)"]
    QVI["vLEI issuer (QVI)"]

    SEDI -. "identity endorsement" .-> Practitioner
    Role --> Practitioner
    Role --> Organization
    LOU -. "assigns LEI" .-> Organization
    QVI -. "issues vLEI credential" .-> Organization

    style SEDI fill:#ffffff,stroke:#a65c38
    style Practitioner fill:#fff0e8,stroke:#a65c38
    style Role fill:#f5ecfa,stroke:#8563a0
    style Organization fill:#eaf1fa,stroke:#4f79a6
    style LOU fill:#ffffff,stroke:#4f79a6
    style QVI fill:#ffffff,stroke:#4f79a6
```

### Practitioner (clinical, payer, and other)

Practitioner Identity refers to the high assurance identity of individual healthcare practitioners within the ecosystem. This includes clinicians, administrative staff, and other roles that require verified identity for access to healthcare systems and data. Ensuring the accurate identification and verification of practitioners is essential for maintaining data integrity, security, and compliance with regulatory requirements. The identity verification process may involve validating professional credentials, licenses, and other relevant information to establish the practitioner's authenticity and trustworthiness.

Some Practitioners may have been issued an NPI. The NPI system is not seen as a high assurance, nor a good mechanism going forward. The NPI, when known, can be associated with the Practitioner through a slice on the Practitioner.identifier. However this value is simply like any other demographic when it comes to identity verification.

### Practitioner Role

The practitioner acts as a user, often on behalf of a healthcare or payer organization. The practitioner's personal identity in SEDI and uses a **portable practitioner identifier** intended to remain the same when the person moves between or works at multiple organizations. Professional licensure is separate when relevant, and an organizational credential describes the practitioner's role and delegated authority at a particular organization. The organization has its own identity, potentially using LEI/vLEI. FHIR `PractitionerRole` relates the practitioner and organization in a particular role; it does not replace verification of the credential. SEDI identifier issuance and governance remain to be confirmed.

For example, a clinician may have different roles at two organizations. A consent rule permitting access only as a clinician at one organization does not necessarily permit the same person to access the data while acting for the other. The relying party considers the individual, the organization, the role, the requested action, and applicable consent and policy together. The credential relationships, FHIR mapping, and open decisions are described in [Practitioner and Organization Identity](practitioner-organization-identity.html).

### Organization Identity

Organization Identity refers to the high assurance identity of an organization within the healthcare ecosystem. This includes health systems, payers, and other healthcare-related organizations. Verifying the identity of an organization ensures accurate access control, record management, and compliance with regulatory requirements. The identity verification process may involve validating legal entity identifiers (LEI), organizational structure, and other relevant credentials to establish the organization's authenticity and trustworthiness.

An organization's LEI identifies the legal entity; it is not the SEDI identifier of a practitioner acting for it. Organizational credentials and the individual's role credential can provide complementary evidence.

## Business to Business

Business to Business refers to the interactions and relationships between different healthcare organizations. This includes scenarios where organizations exchange data, collaborate on patient care, or engage in joint initiatives. Ensuring the accurate identification and verification of both parties is essential for maintaining data integrity, security, and compliance with regulatory requirements. This process may involve authenticating the identities of the organizations, verifying their credentials, and managing consent and access controls for shared data.

This includes Healthcare Provider to Payer, Payer to Payer, and Healthcare Provider to Healthcare Provider interactions.

The Identities use must be high assurance to ensure the accuracy, security, and trustworthiness of the interactions and data exchanges between healthcare organizations. High assurance identities help mitigate risks related to data breaches, unauthorized access, and compliance violations, thereby supporting the overall integrity and reliability of the healthcare ecosystem.

Patient Identity must utilize the Golden Patient Identity to ensure accurate identification and verification of individuals within the healthcare ecosystem.

The B2B interactions will be initiated by an individual, but that interaction will be conducted on behalf of the organization they represent. This ensures that the organization is accurately identified and authenticated, and that the appropriate access controls and consent mechanisms are applied to the data being exchanged. High assurance identities for both the individual and the organization are critical to maintaining the security, integrity, and trustworthiness of these interactions within the healthcare ecosystem.
