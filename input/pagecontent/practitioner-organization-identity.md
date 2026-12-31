This page describes the approach for identifying a practitioner acting in a role for an organization.

## The components in plain language

| Component | What it contributes | What it does not establish by itself |
|---|---|---|
| **SEDI** (State-Endorsed Digital Identity) | A state-endorsed personal digital identity. Utah's approach was discussed as the identity anchor for a practitioner. | A professional license, an organizational role, or authorization to access a patient record. |
| **ACDC** (Authentic Chained Data Containers) | A way to express verifiable claims and link credentials to other credentials. Separate credentials can represent personal identity, a license, and an organizational role. | Whether an issuer is trusted or a particular request is authorized. |
| **KERI** (Key Event Receipt Infrastructure) | Identifiers and key event logs that support verification of control and changes in cryptographic key state. Witnesses can provide receipts and access to key event information. | That an identifier belongs to a particular person or that a professional license remains valid. |
| **LEI / vLEI** | An LEI identifies an eligible legal entity; a vLEI credential provides verifiable assertions in the GLEIF ecosystem, including organizational and certain role credentials. | A practitioner's SEDI identity, or an automatic grant of access. |
{: .grid}

In the pattern, SEDI is the source of the practitioner's personal identity; ACDC is the credential and chaining mechanism; and KERI supports the identifiers and key verification used by the credential ecosystem. The organization has its own identity, potentially an LEI and vLEI; it is not itself identified by the practitioner's SEDI. ACDC is not synonymous with SEDI or vLEI, and using the same technology does not by itself establish trust across their issuers.

## Portable practitioner identifier

This guide calls the identifier a **portable practitioner identifier**: a persistent personal identifier intended to be used for the same practitioner across participating organizations. The design intent is one common personal identifier per practitioner within this approach, rather than a different personal identifier for each employer. A clinician moving from Organization A to Organization B keeps the same personal identifier; a clinician practicing at both uses it at both. Separate role relationships and credentials identify the capacity and organization in which the practitioner acts.

The identifier identifies the person, not a role, employer, license, or grant of access. Its use across organizations depends on the participating trust framework and appropriate privacy protections; a common identifier can enable correlation of activity. Portability does not mean that identity, credentials, or authorization can never be revoked, replaced, or corrected.

SEDI is the anchor for this identifier. Whether the identifier is assigned by SEDI, created by its holder and endorsed, or otherwise established, and how uniqueness, replacement, recovery, and acceptance across organizations are governed, remain to be confirmed against the applicable SEDI specification. The one-identifier model is a design objective, not a claim that SEDI already guarantees one identifier per person or that other personal identifiers cannot exist.

## Illustrative credential relationships

The following is a logical relationship, not a prescribed ACDC schema or a claim that all credentials are issued by the same authority.

```mermaid
flowchart LR
    S["State-endorsed personal identity<br/>Practitioner SEDI identifier"]
    L["Licensing authority credential<br/>License and subject reference"]
    R["Organization role credential<br/>Practitioner, organization, role, authority"]
    O["Organization identity<br/>LEI / vLEI where applicable"]
    S --> L
    S --> R
    L -. "license evidence when required" .-> R
    O --> R
    R --> V["Relying party verifies<br/>and applies access policy"]
```

1. A practitioner has a personal identity anchored in SEDI, with a portable practitioner identifier intended to remain the same across organizations. Establishing identity and proving control of the corresponding authenticator are distinct steps.
2. A licensing authority may issue a separate professional credential that refers to the same person and asserts a license, its scope, and validity. A license is not itself a SEDI credential. Not every organizational role requires a professional license.
3. An organization, or an issuer acting with its authority, may issue a separate role credential relating that practitioner to the organization, role, and any delegated authority or limitations. The organization can establish its own identity using its LEI and, where applicable, vLEI evidence.
4. The relying party verifies the applicable evidence and its relationships, authenticates the person presenting it, and applies its own access and consent policies. Credential evidence informs but does not replace an authorization decision.

The exact means of referencing a SEDI identifier from a license or role credential, the credential schemas and required attributes, and whether a role credential chains directly to a license are still to be determined. The diagram does not require all evidence to form one linear chain or imply that an organizational vLEI and a state-endorsed personal credential share a common trust root.

## FHIR representation

Identifiers describe the thing identified, not the credential holder's employer merely because it appears in the same transaction. The following is a conceptual mapping to FHIR R4, not a new profile or a specified credential transport:

| FHIR resource or element | Intended meaning |
|---|---|
| [`Person.identifier`](https://hl7.org/fhir/R4/person.html) | The individual's SEDI identifier when representing the person independently of a healthcare role. `Person.link` may associate a Person with a Practitioner where appropriate. A Person resource is not required in every exchange. |
| [`Practitioner.identifier`](https://hl7.org/fhir/R4/practitioner.html) | An identifier of the practitioner as a person, including a SEDI identifier if applicable; NPI and other identifiers retain their own systems and meanings. Professional qualifications may be represented in `Practitioner.qualification`. |
| [`Organization.identifier`](https://hl7.org/fhir/R4/organization.html) | An identifier of the organization, such as its own LEI; an LEI belonging to an organization is not the practitioner's personal identifier. |
| [`PractitionerRole`](https://hl7.org/fhir/R4/practitionerrole.html) | `practitioner` and `organization` identify the parties; `code`, `specialty`, and `period` can describe the relevant role and its timeframe. `identifier`, if used, identifies the role relationship, not the individual or organization. |
{: .grid}

For example, one clinician uses the same portable practitioner identifier for a `PractitionerRole` as a physician at Organization A and a different role at Organization B. Ending the role at A does not by itself end the person's identity, license, or role at B. A role record can describe the relationship, but its existence alone does not establish that a credential is valid or that the practitioner is authorized for a particular request. A role may also be more granular than a FHIR record, so the verified credential's scope and the requested action must be evaluated.

The existing LEI-related artifacts include profiles for individual resources and `PractitionerRole`; they do not define a SEDI identifier system or implement this mapping. Those artifacts and their examples require review against this approach. In particular, an organization's LEI must not be interpreted as the personal or role identifier merely because it appears in an existing example.

## Using and verifying the evidence

In an illustrative request, a practitioner signs in, selects the organization and role in which they are acting, and requests access. A receiving system needs evidence linking the authenticated user to that practitioner and the selected role. An organization-only client credential can identify the calling organization or application, but does not by itself identify the human user or prove their role.

The verifier evaluates, as applicable:

1. **Identity and presentation:** whether the personal identity issuer is accepted and the authenticated user or presenter is bound to the identity and the request, with the assurance required by the relying party. Possession of an identifier or a copied credential alone is not proof of control.
2. **Credential integrity and trust:** issuer and subject identifiers, credential schema, signatures, issuer authority, and applicable chains or linked evidence. KERI key state and witness evidence can support verification of signatures and key control; they do not independently establish legal identity or issuer authority.
3. **Relationships and status:** whether the license, when needed, applies to the same practitioner and is current; whether the role was issued by or for the correct organization, applies to that practitioner, is current, and covers the role and delegated scope asserted. Check applicable issuance, expiration, and revocation/status evidence for each required credential.
4. **Access decision:** the action, patient, purpose of use, consent restrictions, organizational policies, and other applicable requirements. An identity or valid role credential alone does not grant access.

For example, a policy restricting a named clinician across organizations is different from one permitting that clinician only while acting in a specified role for Organization A. The latter must not be satisfied by the same clinician's role at Organization B. Audit information should preserve the individual, organization, and role actually used, subject to applicable privacy and security policy.

TODO: An identifier in a transaction might refer to a role credential or evidence package, but its format, discovery, resolution, access control, and binding to the authenticated session are open questions. An identifier or a FHIR reference is not itself a credential, and an OIDC ID token is not an OAuth access token. How this evidence is conveyed alongside OAuth, UDAP, or other transactions remains to be specified with FAST Security.

## authorization assertions in a transaction

The relying party will get authorization assertions (OAuth), within that must be the evidence of the practitioner, their role, and the organization on whose behalf they are acting. This ensures that access decisions can be made based on the combined context of the individual's identity, their authorized role, and the organization they represent.

TODO: Explain how this is done... is it done with multiple oauth nested assertions (token binding)? Does the evidence need to be included in each assertion, or can it be referenced externally? How is the binding between the authenticated session, the practitioner, their role, and the organization maintained and verified? How is the assurance level of each identity asserted?

TODO: When a patient subject is involved, how does that appear? Does it simply appear as a FHIR Identifier, or is there some verifiable assertion needed?

## Status, changes, and open decisions

Identity, license, and organizational role have separate lifecycles. A change to an organization's privileges should be independently manageable without reissuing the personal identity; a revoked or expired license may make a role unusable when that license is required, even if the role credential itself has not been revoked. A revoked role at one organization does not automatically revoke unrelated roles elsewhere. The verifier must evaluate the required evidence rather than assume automatic cascading revocation.

TODO: The workgroup still needs to decide the applicable SEDI specification and identifier representation, acceptable issuers and trust frameworks, credential schemas and subject references, role and authorization attributes, transport and session binding, and FHIR profiles or extensions. The mechanisms for obtaining and checking current credential status, the effect of upstream revocation, validation frequency, caching, cross-organization revocation, and behavior when status is unavailable also remain open. A KERI key event log or witness receipt is not a substitute for checking credential or license status. Until policy and mechanisms are agreed, an unavailable or stale status cannot be treated as proof that a credential is current.

## References

- [ACDC specification](https://trustoverip.github.io/kswg-acdc-specification/) and [KERI specification](https://trustoverip.github.io/kswg-keri-specification/).
- [KERI Foundation](https://keri.foundation/) and [LEI and vLEI Primer](LEI_vLEI_primer.html).
- The December 17 meeting described Utah SEDI; an authoritative SEDI specification and version still need to be identified by the workgroup.
- [LEI and vLEI Profiling](LEI_vLEI_Profiling.html) discusses organizational credentials and FAST Security integration; its role mapping remains subject to the design decisions above.
