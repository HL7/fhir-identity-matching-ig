// =====================================================================
// FAST Identity — Organization Identity (LEI + vLEI)
// Draft for FAST Identity STU3 discussion (co-leads workgroup)
// Author: Mark Scrimshire / Onyx Health
// Base: US Core 6.1.0 Organization (which constrains FHIR R4 Organization)
//
// Design:
//   - LEI  = the organization's legal entity identifier (ISO 17442,
//            issued under GLEIF). Modeled as Organization.identifier.
//   - vLEI = a verifiable credential associated with the LEI, carried
//            using the VLEI attachment extension on the LEI Identifier.
//
// NOTE: placeholder canonical host (fast.hl7.org) and LEI system URI
// should be confirmed against the official GLEIF/HL7 registrations.
// =====================================================================



// ---------------------------------------------------------------------
// CodeSystem: vLEI credential status
// ---------------------------------------------------------------------

CodeSystem: VLEIStatusCS
Id: fast-identity-vlei-status
Title: "vLEI Credential Status Code System"
Description: "Lifecycle status of a verifiable LEI (vLEI) credential."
* ^caseSensitive = true
* ^experimental = true
* #active  "Active"  "Credential is issued and currently valid."
* #revoked "Revoked" "Credential has been revoked by the issuer."
* #expired "Expired" "Credential validity period has ended."


ValueSet: VLEIStatusVS
Id: fast-identity-vlei-status-vs
Title: "vLEI Credential Status Value Set"
Description: "Lifecycle status of a verifiable LEI (vLEI) credential."
* include codes from system VLEIStatusCS
* ^experimental = false


// ---------------------------------------------------------------------
// Profile: FAST Identity Organization
// ---------------------------------------------------------------------

Profile: FASTIdentityOrganization
Parent: $USCoreOrganization
//Id: fast-identity-organization
Title: "FAST Identity Organization"
Description: "US Core 6.1.0 Organization constrained for FAST Identity STU3: adds the organizational LEI, which may carry a vLEI credential attachment. US Core NPI/CLIA identifier slices and open slicing are preserved."

// Add an LEI slice alongside the US Core NPI/CLIA slices (slicing is open in US Core).
* identifier contains lei 0..1 MS
* identifier[lei] only LEI
* identifier[lei].system 1..1 MS
* identifier[lei].value 1..1 MS
* identifier[lei] ^short = "Legal Entity Identifier (ISO 17442)"
* identifier[lei] ^patternIdentifier.system = "https://www.gleif.org/lei"
