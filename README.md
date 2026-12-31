# HL7 Patient Matching

Implementation Guide - Interoperable Digital Identity and Patient Matching

## View the IG

- [Current build](https://build.fhir.org/ig/HL7/fhir-identity-matching-ig/branches/master/)
- [github repository](https://github.com/HL7/fhir-identity-matching-ig/)

## Scope

This project is intended to enhance interoperability among patient matching and digital identity management approaches. It will leverage and build on existing and emerging standards and augment with best practices for identity verification. This is currently a gap not addressed directly by other identity related efforts.

For more information about this project see the project [Confluence Page](https://confluence.hl7.org/display/PA/Patient+Matching+PSS)

[Confluence Home FAST Identity and Patient Matching](https://confluence.hl7.org/spaces/FAST/pages/358254757/Interoperable+Digital+Identity+and+Patient+Matching)

## Why the change for STU3

See [unified identity token payload discussion](unified-identity-token-payload-discussion-v0.1.md)

### Commercial patient identity services

The following examples offer capabilities relevant to patient identity proofing or authentication:

- [CLEAR1](https://identity.clearme.com/industries/healthcare) offers reusable identity verification for healthcare workflows, including patient onboarding and medical record access.
- [ID.me](https://www.va.gov/resources/verifying-your-identity-on-vagov/) provides identity verification and sign-in for services including VA.gov.
- [LexisNexis Risk Solutions](https://lexisnexisrisk.com/en-us/healthcare/identity-verification) offers identity proofing and authentication for healthcare registration, login, and access.

These are examples, not endorsements or a complete list. Their capabilities differ; inclusion does not establish support for the proposed Golden Patient Identifier, `$IDI-match`, or all IG requirements. Implementers must confirm the applicable assurance, integration, privacy, and trust requirements.

### Commercial practitioner and organization identity services

These examples provide different pieces of the proposed approach:

- [Provenant](https://provenant.net/) and [Veridian](https://veridian.id/solutions/vlei-gleif) are listed by [GLEIF as qualified vLEI issuers](https://www.gleif.org/en/organizational-identity/get-an-lei-vlei/get-a-vlei). vLEI credentials can support organizational identity and certain organizational roles.
- [Verifiable](https://verifiable.com/) offers practitioner credentialing and primary-source verification services, which can support review of professional qualifications.

These examples are not endorsements and do not establish support for SEDI, the proposed portable practitioner identifier, or the complete practitioner-to-role-to-organization design. SEDI issuance and integration, role credential profiles, and trust policies remain to be determined.

### TODO and Notes

This is not an ordered list, but rather a collection of items that need to be addressed in the IG.  Some of these are questions that need to be answered, some are items that need to be added to the IG, and some are items that need to be clarified.

- Determine how duplicate Golden Patient Identifiers are detected and linked or reconciled, including any coordination needed among identity providers.
- Determine which patient identity issuers and identifiers participating organizations will trust.
- Determine how authorized parties can obtain current patient demographics using a Golden Patient Identifier, including privacy protections for sensitive demographics.
- Do we define STU3 as a backward compatible version, where we add breaking changes in the version after that? Tefca and cms alignment may be hard.
- Latest allows for multiple golden identifiers. do we want that?
- I understand that the system value for all LEI/vLEI identifiers is "https://www.gleif.org/lei"
- Consider an overview diagram connecting the patient Golden Identifier approach with the separate SEDI, GLEIF, and LEI concepts. The practitioner-to-role-to-organization relationship is already diagrammed.
- Clarify the boundaries among FAST Identity, FAST Security, FAST National Directory, and Credential Service Providers (CSPs) so the IG shows how the specifications work together within an end-to-end trust model.
  - What affect does FAST Identity have on NDH
  - How does FAST Security use the concepts in FAST Identity
  - What are the responsibilities assigned to CSP without explicit "how" 
- Incorporate plain-language explanations and consistent terminology, including use of “Credential Service Provider (CSP).” -- This is done closer to publication so that the AI summary is across the IG as it will be published.
- Continue evaluating how vLEI, organizational credentials, delegated authority, and emerging models such as SEDI should be referenced within the IG without expanding beyond FAST Identity’s intended scope.

### Need decisions

- Is this IG US realm specific? This is my understanding, but it includes artifacts attempting to be universal which are throwing errors when us-core compliance is checked. See [golden record identity design brief](https://build.fhir.org/ig/HL7/fhir-identity-matching-ig/en/golden-record-identity-design-brief.html). This brief incorrectly presents profiles and slices as durable things, when the only thing that identifies a golden patient identifier is the `Identifier.type` coded as `golden`. This also radically changed an existing profile and type for golden that exists in fast-identity-patient.fsh. 
- Is the logical model useful? It is unclear that anyone finds this useful. Its names generate many FHIR element-name warnings; the existing names are being preserved.
  - https://build.fhir.org/ig/HL7/fhir-identity-matching-ig/branches/master/en/StructureDefinition-identity-assertion.html
  - https://build.fhir.org/ig/HL7/fhir-identity-matching-ig/branches/master/en/StructureDefinition-oidc-token.html
- Unclear how FAST Security, which is defined using Certificate trust, needs to change to be using vLEI for organization identity verification.
- Do we need to have a statement about post quantum cryptography?
- Confirm the SEDI specification, portable practitioner identifier issuance and governance, credential schemas and references, and organizational role and authority attributes.
- Determine how credential evidence is transported and bound to the authenticated session, including its integration with FAST Security.
- Define credential and license status checks, revocation effects, validation frequency, caching, and behavior when status is unavailable.
- RelatedPerson would use the same digital identity that Patient uses, but that identity would not be considered a Golden Patient Identifier. Thus there needs to be profiling on RelatedPerson to ensure proper handling of digital identities without conflating them with the Golden Patient Identifier.
- Can a patient reuse their Golden Patient Identifier as a related person identifier? Thus there is one kind of Digital Identity that can serve both roles, but it would not be considered a Golden Patient Identifier when used as a related person identifier. If so, then we likely need some key term for this Digital Identity that can be used for either of these roles (Patient or RelatedPerson), but can't be used for Practitioner or Organization identities.
- Given we are recommending that commercial IdP solution be used for Patients and Related Persons; why is that not the solution for Practitioners? Practitioners are people too. This is especially important when the intent of the Practitioner digital identity is to uniquely and verifiably assert their identity across multiple organizations and roles. 
- Doesn't a State (SEDI) based identity solution for practitioners make it not a portable identity across multiple states? If practitioners need to assert their identity across different states and organizations, relying solely on a state-specific identity could limit interoperability and portability.
- 
