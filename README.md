# HL7 Patient Matching 

Implementation Guide - Interoperable Digital Identity and Patient Matching

## View the IG

- [Current build](https://build.fhir.org/ig/HL7/fhir-identity-matching-ig/branches/master/)
- [github repository](https://github.com/HL7/fhir-identity-matching-ig/)

## Scope

This project is intended to enhance interoperability among patient matching and digital identity management approaches. It will leverage and build on existing and emerging standards and augment with best practices for identity verification. This is currently a gap not addressed directly by other identity related efforts.

For more information about this project see the project [Confluence Page](https://confluence.hl7.org/display/PA/Patient+Matching+PSS)

## Why the change for STU3

See [unified identity token payload discussion](unified-identity-token-payload-discussion-v0.1.md)

### TODO and Notes

This is not an ordered list, but rather a collection of items that need to be addressed in the IG.  Some of these are questions that need to be answered, some are items that need to be added to the IG, and some are items that need to be clarified.

Those that have Patient data, will work with an idp to get LEI issued, and record that value in the Patient.identifier.

How will duplicate LEI issued will get merged/linked?

will the community trust all LEI issued by some set of IDPs? Regardless of if they ever identified as a patient or user?

need transactions identified between IDPs to assure non-duplicate issuance.

need transaction for authorized retrieval of LEI details given an LEI.
- usecase. New patient shows up and has an LEI. Thus the healthcare organization can get the current Demographics given that LEI. So the patient does not need to provide demographics independently.

will LEI support sensitive demographics? Will they be able to protect them? (sexual orientation, gender identity, etc) If this is not part of the LEI, then there is still recognition of the need for the FHIR Patient elements.

Do we define STU3 as a backward compatible version, where we add breaking changes in the version after that? Tefca and cms alignment may be hard.

- I need help understanding the 'brief §' use such as 'brief §4'
- Latest allows for multiple golden identifiers. do we want that?
- New extension OrganizationVLEI, should be harmonized with VLEI extension. These should be extensions on Identifier, not Organization element.
- I understand that the system value for all LEI/vLEI identifiers is "https://www.gleif.org/lei"
- Need diagramming of all of the new concepts: SEDI, GLEIF, LEI, Golden Identifier, etc...
- Clarify the boundaries among FAST Identity, FAST Security, FAST National Directory, and Credential Service Providers (CSPs) so the IG shows how the specifications work together within an end-to-end trust model.
  - What affect does FAST Identity have on NDH
  - How does FAST Security use the concepts in FAST Identity
  - What are the responsibilities assigned to CSP without explicit "how" 
- Incorporate plain-language explanations and consistent terminology, including use of “Credential Service Provider (CSP).” -- This is done closer to publication so that the AI summary is across the IG as it will be published.
- Continue evaluating how vLEI, organizational credentials, delegated authority, and emerging models such as SEDI should be referenced within the IG without expanding beyond FAST Identity’s intended scope.
- Bring back the IDI-MATCH operation. It will need to be further improved to allow for clients to request the organizations where the matched patient has data.
- KERI is Key Event Receipt Infrastructure. - https://keri.foundation/ -- use for user identity
- I removed the vendor names (Clear and id.me) at the request of CMS leadership. 


### Need decisions

- Is the logical model useful? It is unclear that anyone finds this useful. It throws many errors as it uses OAuth names and those are not valid element names in FHIR.
  - https://build.fhir.org/ig/HL7/fhir-identity-matching-ig/branches/master/en/StructureDefinition-identity-assertion.html
  - https://build.fhir.org/ig/HL7/fhir-identity-matching-ig/branches/master/en/StructureDefinition-oidc-token.html
- Is it agreed that user identity is through OAuth jwt token; where as vLEI/LEI is for organization identity?
  - Thus vLEI/LEI is only used for organization identity, not for individual user identity.
  - OAuth JWT is used for Patient-as-a-user, Practitioner-as-a-user, RelatedPerson-as-a-user.
  - OAuth JWT identity is used in the Golden-Patient-Identity as an Patient.identifier slice.
  - OAuth JWT identity can be 
- Unclear how FAST Security, which is defined using Certificate trust, needs to change to be using vLEI for organization identity verification.
- Do we need to have a statement about post quantium cryptography?
