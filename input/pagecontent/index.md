<div class="stu-note" markdown="1"> 

STU3 is moving to a model where commercial credential issuers play a fundamental role in identity management. Off loading the high-assurance processes to these credential issuers allows healthcare organizations to focus on care delivery while ensuring that identities are verified and trusted.

</div>

This Implementation Guide (IG) defines the use of Digital Identity and Identity token use in healthcare workflows to create more safe and privacy-preserving care; and reduced costs for Providers and Payers. The goal of this IG is to provide methodology to support high-assurance (e.g., IAL2, AAL2, etc) identities for patients, related persons to the patient, healthcare professionals, and organizations involved in healthcare transactions. Cross-organizational communication needs high-assurance identity of the practitioner, their role, and the organization they represent. The Patient identifier communicated needs to be verifiable and trustworthy. Support for Patients to use digital identity when they present or access their health information and payment information. While supporting healthcare workflows where the patient can't provide digital identity information or authentication directly.  The IG aims to ensure that all parties involved can reliably verify identities and maintain trust in the healthcare ecosystem.

## HL7

[HL7](http://hl7.org/), which stands for Health Level Seven, creates standards to help different healthcare computer systems talk to each other. These HL7 standards are a special language or set of rules that lets information be shared between hospitals, doctors’ offices (e.g. Electronic Health Record Systems), labs, patients (e.g. via patient portals), pharmacies, and insurers, among others.

One of the HL7 standards is HL7 FHIR (Fast Healthcare Interoperability Resources). It helps connect healthcare systems, making it easier for doctors, nurses, and other healthcare professionals to share important information about patients. For example, if you have a lab test at a hospital, HL7 FHIR helps send the results to your doctor’s office so they can provide the right care.

A goal of HL7 is to make sure everyone involved in your healthcare has the right information at the right time. Our standards help machines and people, including you, work together to make better decisions for your health. HL7 sets rules that computer systems follow, so they can understand and share information in a consistent and reliable way.

To learn more about HL7, you can visit the website [hl7.org](http://hl7.org/)

The people at HL7 make guides that explain how to use the rules (standards) for different things. These guides bring the rules together and show how to use them for specific purposes.

## This Guide

This guide is divided into several pages which are listed in the menu bar.

- [Home](index.html): The home page provides the introduction and background for this project and general requirements that apply to all workflows described in this guide.
- [Use Cases](use-cases.html): This page provides workflows around core Identity concepts, as well as Use Case workflows that highlight different types of healthcare transactions.
- Patient: This section includes special handling for patient identity management, and related people to that patient.
  - [Golden Identity](golden-identity.html): This page describes the appropriate usage of identity for associating with the subject's data (Patient or Client) for cross-organizational exchange. This includes a digital identity, and user, for the patient or a related person to that patient.
  - [Patient Matching](patient-matching.html): This page provides guidance on matching patients across different healthcare organizations using Golden Patient Identifiers and other identity attributes when no Golden Patient Identifier is available.
- Identity: This section covers identity management for practitioners, and organizations.
  - [Practitioner and Organization Identity](practitioner-organization-identity.html): This page introduces SEDI, ACDC, KERI, the proposed practitioner-to-role-to-organization relationships, and open design questions.
  - [LEI and vLEI Primer](LEI_vLEI_primer.html): This page provides an introduction to LEI and vLEI concepts for organizational identity.
  - [LEI and vLEI Profiling](LEI_vLEI_Profiling.html): This page provides guidance on profiling LEI and vLEI for verifiable organizational identity.
  - [FHIR Identity](identity.html): This page provides best practices for individual and organizational identity management in the healthcare context.
- [Artifacts](artifacts.html): This page provides additional conformance artifacts for FHIR resources.
- [About](about.html): This page includes background, download details, and other relevant information about this IG.
  - [Industry Initiatives](industry-initiatives.html): This page provides information on relevant industry initiatives related to identity management in healthcare.
  - [Glossary](glossary.html): This page provides definitions for terms and concepts used throughout this guide.
  - [Change Log](changelog.html): This page provides a record of changes and updates made to this IG.
