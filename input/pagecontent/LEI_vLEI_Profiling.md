
### B.1 Background and Scope

This guidance defines how the FAST Identity Matching IG profiles the use of the **LEI** and the **vLEI** for **verifiable organizational identity**. 

**In scope.**

- The FHIR `Organization` resource as the carrier of organizational identity.
- The decision rule for when an LEI string is sufficient and when a verifiable LEI credential is required.
- The proposed bridge from a verified organization to an identity-assured individual acting on its behalf, potentially using role credentials. The credential type and FHIR `Practitioner` / `PractitionerRole` profiling remain open.
- Alignment with **UDAP** and the **FAST Security IG**.

**Out of scope.**

- Patient identity matching (covered elsewhere in this IG).
- The wire-level mechanics of KERI/ACDC verification (delegated to the GLEIF specifications and to FAST Security guidance on integration of vLEI and associated KERI-based credentials).
- Endpoint-level profiling beyond the touchpoints needed to explain the trust chain.

### B.2 LEI and vLEI — Definitions for Conformance

For use within this IG:

- **LEI** — a 20-character alphanumeric ISO 17442 identifier issued under the GLEIF system. The canonical identifier system URI for FHIR use is `https://www.gleif.org/lei` (see §B.5.1).
- **vLEI** — a verifiable credential issued under the GLEIF vLEI ecosystem, expressed as a KERI/ACDC credential, chained from GLEIF through a Qualified vLEI Issuer (QVI) to the legal entity. References to "the vLEI" in this IG mean the **Legal Entity vLEI Credential** unless explicitly qualified as OOR or ECR.
- **OOR credential** — a vLEI credential binding a named individual to the legal entity in an officially registered role (taxonomy per ISO 5009).
- **ECR credential** — a vLEI credential binding a named individual to the legal entity for a specific engagement context, with the role label defined by the issuing organization.
- **AID (Autonomic Identifier)** — a self-certifying KERI identifier whose value is mathematically derived from its controlling key state. The vLEI credential subject is identified by an AID. AIDs are stable across key rotations and are independent of the X.509 PKI; verification proceeds via the AID's KERI Key Event Log (KEL), resolved through one or more OOBI URLs.
- **KEL (Key Event Log)** — the tamper-evident, append-only log of all key events for an AID (inception, rotations, delegations). Verifiers consult the KEL to confirm the current key state of the AID at the time a credential was signed.
- **OOBI (Out-Of-Band Introduction)** — information that can allow a relying party to discover KERI verification material for an AID. See §B.5.2 for its relationship to credential verification.

### B.3 Profiling Principle: Identifier vs. Credential

The single most important profiling principle in this section is the distinction between an **identifier** and a **credential**:

- The **LEI is an identifier**. It tells you *which* legal entity is being referred to. It belongs in `Organization.identifier`.
- The **vLEI is a credential**. It carries verifiable assertions about a legal entity and does not replace the LEI in `Organization.identifier`. The credential and its status must be verified before relying on its assertions.

A FHIR resource can carry the LEI as a structured `identifier` and, optionally, the vLEI credential as an attachment in an extension on that identifier.

FHIR resources are mutable and may be re-served. The presence of an attachment is not a validation result; a verifier must check the credential and sufficiently current status evidence under the applicable trust framework.

### B.4 Decision Matrix — LEI and vLEI Use

The following matrix illustrates the distinction between identification and evidence that may support authentication or delegation. It does not require vLEI for every transaction; acceptable evidence and assurance depend on the trust framework.

#### B.4.1 Matrix: Organizational Identity Assurance

| Scenario | What the LEI provides | Additional evidence |
|---|---|---|
| Directory listing or cross-network record linkage | Identifies the legal entity being referenced. | The directory or recipient determines how to validate the record and its association. |
| OAuth client registration or FHIR exchange | Identifies the claimed organization; it does not authenticate a client or presenter. | A vLEI may provide organizational evidence alongside UDAP and other credentials accepted by the trust framework. |
| A person or system acting for an organization | Identifies the organization, not the actor's role or authority. | Role or delegation evidence, authentication, and authorization policy are evaluated separately. A vLEI role credential is a possible mechanism. |
| Audit of an action | Identifies an organization named in an audit record. | Attribution depends on the evidence, authentication, logging, and applicable policy; a credential alone does not establish non-repudiation. |
{: .grid}

#### B.4.2 Plain-English Decision Rule

> **Use an LEI to identify an eligible legal entity.** When authentication or delegated authority is needed, evaluate the evidence required by the relevant trust framework. A vLEI can provide verifiable organizational or role assertions, but is not an automatic access grant.

### B.5 Organization Resource Profiling

#### B.5.1 LEI as `Organization.identifier`

The LEI is conveyed as an entry in `Organization.identifier` with the following semantics:

- `system` = `https://www.gleif.org/lei` (canonical GLEIF URI for the LEI)
- `value` = the 20-character LEI string (uppercase per ISO 17442)
- `use` and `type` may be populated when applicable; the current LEI profile does not fix either value.

The LEI can coexist with NPI, Tax ID, and OID identifiers. The [FAST Identity Organization profile](StructureDefinition-FASTIdentityOrganization.html) makes its LEI slice optional; the [Organization LEI profile](StructureDefinition-OrganizationLei.html) requires an LEI. The LEI format invariant checks length and characters, not the checksum or registration.

#### B.5.2 Conveying a vLEI credential

The [LEI Identifier profile](StructureDefinition-LEI.html) permits the [vLEI extension](StructureDefinition-VLEI.html) on the LEI identifier. The extension's `valueAttachment` carries the credential data with content type `application/json`. The [FAST Identity Organization profile](StructureDefinition-FASTIdentityOrganization.html) applies that identifier profile to its optional LEI slice.

The attachment carries credential evidence; it does not establish that the credential is authentic, current, or bound to the organization. A verifier checks the credential and its issuer, subject, applicable chain, key state, and status under the relevant trust framework. KERI OOBIs and witnesses may help obtain verification material, but an OOBI or witness receipt is not a substitute for credential-status verification. This guide does not prescribe a FHIR extension or a domain path for OOBI discovery.

#### B.5.3 Example

The [FAST Organization example](Organization-FastOrgExample.html) demonstrates an LEI with a vLEI attachment containing an empty JSON object as a structural placeholder. It is not a valid credential. An actual vLEI attachment requires credential data from the appropriate issuer.

### B.6 Delegation of Authority — Organization to Individual

An organization may delegate authority to an individual, vendor, or system. The following illustrates a vLEI-based approach to an identity-assured individual, rather than a completed profile. The proposed SEDI identity anchor and role-credential mapping are described in [Practitioner and Organization Identity](practitioner-organization-identity.html).

#### B.6.1 The Trust Stack

An illustrative delegation trust stack connects GLEIF-rooted organizational evidence with independently established individual identity and a specific transaction:

1. **GLEIF** — root of trust for the vLEI ecosystem.
2. **Qualified vLEI Issuer (QVI)** — accredited by GLEIF to issue Legal Entity, OOR, and ECR credentials.
3. **Legal Entity vLEI Credential** — anchors the organization (the LEI).
4. **Role credential** — issued by the organization or an authorized issuer, potentially an OOR or ECR, binding an individual to a role or engagement context.
5. **Individual digital identity** — independently proofed at the level required by the relying party. The proposed practitioner identity anchor is SEDI.
6. **Authentication assertion** — the individual authenticates at the level required for the transaction.
7. **Transactional authority** — the relying party verifies the applicable evidence and session, then evaluates the requested action against consent and access policy.

Identity proofing is independent of the vLEI: personal identity evidence and organizational role evidence answer different questions. Neither establishes the other or automatically authorizes a request.

#### B.6.2 OOR vs. ECR — Choosing the Right Credential

| Aspect | OOR (Official Organizational Role) | ECR (Engagement Context Role) |
|---|---|---|
| Role taxonomy | ISO 5009 (general-business roles: CEO, CFO, etc.) | Defined by the issuing organization for a specific context |
| Stability | Long-lived; tied to public corporate roles | Often time-bounded or scoped to a transaction class |
| Healthcare fit | Limited (few healthcare-specific roles in ISO 5009) | High — encodes "authorized for prior auth," "authorized for regulatory filing," "data exchange representative" |
| When to require | Board attestations, public regulatory filings, signed corporate disclosures | Day-to-day transactional authority across FHIR APIs, TEFCA exchange, payer-provider workflows |
{: .grid}

An ECR may be useful for an engagement context, while OORs address official organizational roles. The practitioner credential profile and the use of these credential types remain under discussion.

#### B.6.3 Identity Assurance

An OOR/ECR credential can bind an *individual subject identifier* to an organizational role. The individual identity proofing process is separate from this binding. The following are illustrative assurance considerations, not newly agreed practitioner credential requirements:

- The relying party assesses the identity proofing assurance required by its policy.
- The session in which the credential is exercised is authenticated at the assurance level required by its policy.
- The relying party verifies both the applicable organizational and role evidence and the assurance of the underlying identity and authentication.

FHIR profiling of a role credential to `PractitionerRole`, including whether OOR/ECR is appropriate, remains to be specified.

### B.7 Alignment with UDAP and the FAST Security IG

This guidance is intended to be **layered on top of**, not in conflict with, UDAP and the FAST Security IG. The vLEI does not displace UDAP's PKI-based client identity; it complements it by adding a **legal entity** layer beneath the existing **endpoint / client** layer.

#### B.7.1 The Existing UDAP Pattern

UDAP today identifies an OAuth client by binding it to an X.509 certificate whose subject identifies the client and whose issuer is a trusted CA. The certificate establishes:

- *Which TLS endpoint or OAuth client* is making the request;
- *That the certificate was issued by a recognized CA*.

It does **not** by itself establish that the legal entity behind the client is who it claims to be globally. In a multi-network world (TEFCA, CMS Aligned Networks, payer-provider, vendor ecosystems), CA-rooted trust fragments along network boundaries.

#### B.7.2 What the vLEI Adds

A Legal Entity vLEI Credential can provide evidence of legal-entity identity alongside X.509-based UDAP credentials. A relying party still needs to verify the credential, establish its relationship to the client, and apply its own trust policy.

Two integration patterns are anticipated for FAST Security:

1. **Side-by-side.** The X.509 certificate authenticates the OAuth client; the relying party also verifies a Legal Entity vLEI credential and its binding to that client. An `Organization` LEI identifier may carry the credential as an attachment, but transaction transport and binding are not specified here.
2. **vLEI-native.** Authentication using KERI/ACDC primitives is a possible future integration approach, but no such OAuth or UDAP transaction profile is defined here.

##### B.7.2.1 Why this matters: durability across PKI lifecycle events

A practical motivation for layering the vLEI under UDAP is that vLEI-based legal-entity identity is **durable across trust boundaries and PKI lifecycle events** in a way that X.509-based identity is not. (The educational framing of this point appears in §A.4.1; the security-engineering implications are summarized below.)

| Event | Effect on X.509 / UDAP identity | Effect on vLEI legal-entity identity |
|---|---|---|
| Joining a network with a different CA trust list | Client registration and trust may need updating. | Acceptance of vLEI evidence depends on that network's policy. |
| Routine certificate rotation | Certificate-bound artifacts may need updating. | The legal entity and its KERI identifier can remain the same; credential status and bindings still need verification. |
| Key compromise | Revocation and recovery may be necessary. | The effect on keys, credentials, and downstream trust depends on the compromise and recovery policy. |
| CA distrust or TLS provider change | TLS or client authentication may need remediation. | The legal-entity identifier remains distinct from the TLS certificate; availability and acceptance of evidence still matter. |
| OAuth client implementation change | Client registration or software statements may need updating. | The new client must be bound to the organization using evidence accepted by the relying party. |
{: .grid}

The LEI and a KERI identifier can provide continuity independent of a particular TLS certificate. A vLEI credential may nevertheless expire or be revoked, and each relying party must assess current status and trust.

#### B.7.3 Authorization-Time Mapping

When a relying party processes an OAuth/UDAP request:

| Layer | Question answered | Mechanism |
|---|---|---|
| TLS | Is the channel authentic and confidential? | Server X.509 cert |
| OAuth client auth | Which registered client is this? | UDAP / X.509 client cert / private_key_jwt |
| **Legal entity** | **Which legal entity is behind this client?** | **Legal Entity vLEI** |
| **Acting individual** | **Which proofed person is making this request, and on whose behalf?** | **Personal identity, authentication, and role evidence appropriate to the trust framework** |
| Authorization | What is this combination allowed to do? | Scopes, purpose-of-use, network policy |
{: .grid}

Profiling each layer is the responsibility of the IG that owns it. The **legal entity** and **acting individual** layers are owned by FAST Identity (this IG); the **client auth** layer is owned by FAST Security; the **TLS** layer is owned by deployment guidance.

### B.8 Use Case Walkthroughs

This section illustrates five relationship patterns. The credentials and assurance levels in these examples are possibilities, not requirements that every participant use vLEI, an ECR, or a particular assurance level. Trust frameworks determine which evidence is accepted.

A summary at the end (§B.8.6) consolidates the credential picture across all five.

#### B.8.1 Provider ↔ Organization

**Scenario.** A licensed clinician practices at one or more healthcare organizations. A relying party — another provider, a payer, a network — needs to be confident both that the organization is who it claims to be and that this clinician is genuinely associated with it in a specific role.

**Parties.**
- *Organization* — e.g., Acme Health System, a hospital, clinic, or group practice (the legal entity).
- *Provider* — an individual clinician (physician, nurse practitioner, etc.) with an identity proofed to the assurance level required by the relying party.

**Identity needs.**
- The organization needs an identifiable and verifiable identity, potentially using LEI/vLEI.
- The provider needs an identity proofed to the assurance level required by the relying party.
- The *binding* between provider and organization, including the role/specialty under which the provider acts, must be verifiable.

**Illustrative credentials.**
- *Legal Entity vLEI Credential* — may provide evidence about the Organization.
- *Role credential* — may encode the provider's engagement context (e.g., "attending physician" or "telehealth-authorized clinician for X service line"). Whether an ECR is suitable is an open question.
- Separate personal identity and professional license evidence can establish the provider's identity and qualifications, as required by the relying party.

**FHIR conveyance.**
- `Organization` can carry the organization's LEI in `identifier`.
- `Practitioner` can carry the practitioner's personal identifiers, including a SEDI identifier where applicable.
- `PractitionerRole` links `Practitioner` to `Organization` and can describe the role and specialty. A credential pointer, its format, and any accompanying profiles are not yet specified.

**Decision.** The appropriate organizational evidence and practitioner role credential depend on the trust framework and remain under discussion. An LEI alone does not authenticate the organization.

**Notes.** This use case is the closest analogue to the existing FHIR `Practitioner ↔ PractitionerRole ↔ Organization` pattern. The vLEI does not invent new constructs; it adds *verifiability* to the join. A directory consumer that previously trusted the directory itself can now independently verify the organization and the provider-to-organization binding.

#### B.8.2 Payer ↔ Vendor

**Scenario.** A payer (health plan) engages a third-party vendor — for example, a clearinghouse, a prior authorization automation vendor, an analytics or quality-measurement vendor, or a UM partner — to act on the payer's behalf for a defined scope of work. The vendor's systems issue or receive FHIR transactions that must be attributable to the payer.

**Parties.**
- *Payer* — a legal entity (insurance company, MCO, ACO acting in payer capacity).
- *Vendor* — an independent legal entity contracted by the payer.

**Identity needs.**
- Both parties are independent legal entities and need their own verifiable identity (each has its own LEI and Legal Entity vLEI).
- The vendor (or specific personnel inside the vendor) must be able to *prove* it is acting under the payer's delegated authority for a specific scope, and only that scope.
- A relying party (e.g., a provider organization or a regulator) must be able to verify both who the vendor is *and* what the payer authorized them to do.

**Illustrative evidence.**
- Legal Entity vLEI credentials may provide evidence about the payer and vendor.
- Separate delegation evidence can express which actions the payer authorized the vendor or its personnel to perform. The appropriate credential type and subject depend on the trust framework.

**FHIR conveyance.**
- Two `Organization` resources, each carrying its own LEI and, when available, a vLEI attachment on that LEI identifier.
- Where the vendor "operates on behalf of" the payer for a transaction, this can be conveyed by:
  - An OAuth/UDAP assertion carrying delegation information, where a transaction profile defines its format and binding; and/or
  - The base FHIR `Provenance.agent.onBehalfOf` element referencing the payer Organization.
- `Provenance` can record that an assertion was made by *X* on behalf of *Y*, subject to the applicable transaction profile.

**Decision.** The LEI alone cannot represent delegation; the relying party evaluates identity and delegation evidence under its trust framework.

**Notes.** This is an *organization-to-organization* delegation. Verifying one organization's identity does not establish that another organization has delegated authority to it.

#### B.8.3 Organization ↔ IT Vendor

**Scenario.** A healthcare organization outsources part of its IT stack — for example, EHR hosting, FHIR API publication, identity provider operation, or specific data services — to a technology vendor. The IT vendor operates the infrastructure, but the *data steward* and *legal entity responsible* is the healthcare organization. Relying parties making API calls need to know whose data they are actually receiving.

**Parties.**
- *Healthcare Organization* — the data steward and legal entity ultimately responsible (e.g., the hospital, payer, or provider group).
- *IT Vendor* — the technical operator (e.g., an EHR vendor, API hosting provider, or HIE technical operator).

**Identity needs.**
- The healthcare organization's identity must be the one asserted to relying parties even though the IT vendor's infrastructure is making the API call.
- The IT vendor's own identity must also be discoverable, for accountability and incident response.
- The delegation scope ("operate the FHIR API on behalf of this organization") must be verifiable.

**Illustrative evidence.**
- Legal Entity vLEI credentials may provide evidence about the healthcare organization and IT vendor.
- Separate delegation evidence can describe the IT vendor's authorized scope, such as operating a FHIR API on behalf of the healthcare organization.

**FHIR conveyance.**
- API responses can populate `Organization.identifier` with the healthcare organization's own LEI and optional vLEI attachment, not the IT vendor's LEI.
- The `managingOrganization` pattern in FHIR (e.g., `Patient.managingOrganization`, `Practitioner.qualification.issuer`) continues to refer to the healthcare organization.
- At the OAuth/UDAP layer, the *client* may be the IT vendor. Evidence is needed to bind that client to the healthcare organization and its delegated scope; the transaction mechanism is not defined here.
- `Provenance.agent` may carry both the IT vendor (as the operating agent) and the healthcare organization (as the legal-entity principal) when transactional attribution is required.

**Decision.** Endpoint trust alone does not necessarily establish whose data is being served or the vendor's authority. The trust framework determines acceptable organizational and delegation evidence.

**Notes.** This use case illustrates the distinction between endpoint trust and entity trust (§B.7.1). A verified credential can contribute evidence, but it does not by itself establish the client's delegated authority.

#### B.8.4 Organization ↔ Delegate (Administrative Staff)

**Scenario.** An administrative staff member — a non-clinician — performs actions on behalf of an organization. Examples: a credentialing coordinator updates provider directory entries; a billing administrator submits claims attachments; a compliance officer signs a regulatory filing; a directory admin manages endpoint metadata.

**Parties.**
- *Organization* — e.g., a hospital or payer.
- *Delegate (individual)* — an administrative staff member whose identity is proofed as required by the relying party.

**Identity needs.**
- The organization's identity needs to be verifiable under the applicable trust framework.
- The delegate's identity and authentication need the assurance required by that framework.
- The delegate's authority — *which* administrative actions, in *what* engagement context, with *what* limits — must be verifiable and revocable.

**Illustrative evidence.**
- A Legal Entity vLEI credential may provide evidence about the organization.
- A separate role credential may describe the delegate's role and scope, such as "Provider Directory Administrator" or "Authorized Claims Submitter."
- Personal identity and session authentication are assessed separately at the applicable assurance levels.

**FHIR conveyance.**
- The appropriate representation of an administrative delegate depends on the workflow. Options:
  - `RelatedPerson` is awkward; it is patient-anchored.
  - A `Person` resource linked into a workflow context is one possibility.
  - For directory and registry use cases, FAST Identity may need to define or reuse a non-clinical agent profile. This is flagged in §B.9.
- For audit and attribution, `Provenance.agent.who` can identify the delegate and `Provenance.agent.onBehalfOf` can reference the `Organization`. Credential transport is not defined here.

**Decision.** Administrative actions require an applicable identity, role, and authorization decision. A vLEI can contribute organizational evidence.

**Notes.** Non-clinical staff can act on behalf of an organization. Identity and role representations need to match the specific workflow.

#### B.8.5 Organization ↔ AI Agent

**Scenario.** An AI agent — a software system that takes autonomous or semi-autonomous actions — operates on behalf of an organization. Examples include AI scribes that draft clinical documentation, prior-authorization automation agents that submit and respond to PA requests, claims-processing agents that prepare or adjudicate transactions, patient-communication agents, and orchestration agents that chain together multiple FHIR API calls to complete a workflow. The agent is not a human and cannot be IAL2-proofed, but every action it takes must be attributable to a specific agent identity and bound to the authorizing organization's accountability.

**Parties.**
- *Organization* — the legal entity that has deployed the AI agent and is accountable for its actions (e.g., a hospital, payer, vendor).
- *AI Agent* — a software system identified and managed under the organization's governance.

**Identity needs.**
- The organization needs to be identifiable and verifiable under the applicable trust framework.
- The agent needs an identity and authentication mechanism appropriate to the workflow.
- The agent's authority — *which* actions, *on whose behalf*, *in what context*, *with what guardrails* — must be verifiable, scoped, and revocable.
- Attribution must be unambiguous: actions by the agent are attributable to the agent itself (not generically to "an agent of the organization") *and*, through the credential chain, to the authorizing organization.

**Illustrative evidence.**
- A Legal Entity vLEI credential may provide evidence about the organization.
- Separate agent identity, delegated authority, and optional attestation evidence can describe the agent and its allowed scope. This guide does not establish that an ECR is appropriate for a software agent.
- Where human review or co-signing is required, the workflow and policy must establish the responsible person's authority separately.

**FHIR conveyance.**
- The AI agent does not fit `Practitioner` (it is not delivering care). Candidate FHIR carriers:
  - `Device` is the closest existing fit for a software agent acting in healthcare workflows; `Device.identifier` can carry the agent's AID and `Device.owner` can reference the `Organization`.
  - A FAST Identity non-clinical agent profile (the same gap raised in §B.8.4 for administrative staff) MAY be more appropriate for orchestration agents whose scope exceeds a single device's traditional remit. This is flagged in §B.9.
- For attribution, `Provenance.agent` can identify the agent and the organization on whose behalf it acted. Credential transport is not specified here.
- Where appropriate, `Provenance.agent` can include both the agent and the responsible human.

**Decision.** The LEI alone does not establish an agent's identity or authority. Appropriate evidence and controls depend on the trust framework.

**Notes.** The agent's permitted actions, oversight, and attribution should be considered independently of organizational identity.

#### B.8.6 Cross-Use-Case Summary

| Aspect | Provider ↔ Organization | Payer ↔ Vendor | Org ↔ IT Vendor | Org ↔ Delegate | Org ↔ AI Agent |
|---|---|---|---|---|---|
| Number of legal entities | 1 (org) + 1 individual | 2 (payer, vendor) | 2 (org, IT vendor) | 1 (org) + 1 individual | 1 (org) + 1 software agent |
| Example org-level evidence | Legal Entity vLEI (org) | Legal Entity vLEI (both) | Legal Entity vLEI (both) | Legal Entity vLEI (org) | Legal Entity vLEI (org) |
| Person/system evidence | Personal identity and role | Delegation | Delegation | Personal identity and role | Agent identity and delegated scope |
| Individual assurance | Per trust framework | When an individual acts | When an individual acts | Per trust framework | Applies to a human acting or co-signing, not the software itself |
| Primary FHIR carrier | `Practitioner` + `PractitionerRole` | `Organization` (×2) + `Provenance` | `Organization` (×2) + `Provenance` | Non-clinical agent + `Provenance` | `Device` or non-clinical agent profile + `Provenance` |
| LEI establishes authority? | No | No | No | No | No |
| vLEI required for action? | Per trust framework | Per trust framework | Per trust framework | Per trust framework | Per trust framework |
| Defining trust gap closed | Provider-to-org binding | Cross-entity delegation | Endpoint trust ≠ entity trust | Non-clinical accountability | Attribution and scoping of autonomous AI actions |
{: .grid}

Across all five, an LEI identifies a legal entity but does not by itself authenticate an actor or establish delegated authority.

### B.9 Open Questions and Next Steps

The following items are flagged for resolution before the LEI/vLEI guidance leaves draft status. They map back to action items 10.A–10.D from the 9 April 2026 co-leads call.

1. **Use case → identity model mapping (10.B).** §B.8 enumerates the four primary relationship patterns and their credential needs. The next refinement is to bind each walkthrough to a specific FAST conformance profile and example bundle.
2. **vLEI structural detail (10.D, deepening).** A companion explainer comparing the vLEI's structure and verification model to X.509 chains and OAuth assertions is needed for implementer audiences. §A.4 begins this work; a longer technical note is in scope for the next iteration.
3. **Healthcare relevance of vLEI attributes.** Not all attributes of OOR/ECR credentials are useful in clinical FHIR exchange. The work group will identify which attributes are essential, which are optional, and which should be excluded from FHIR-conveyed metadata to avoid overloading the identity layer with clinical semantics.
4. **Identifier system URI and `IDTYPE` code.** The canonical `Organization.identifier.system` URI for LEI is widely cited as `https://www.gleif.org/lei`; this should be confirmed against current GLEIF guidance and registered as appropriate.
5. **Credential exchange.** How an attached vLEI is conveyed or bound to an OAuth or UDAP transaction is distinct from its representation in FHIR.
6. **Conformance language.** As adoption matures, the matrix in §B.4.1 should be re-expressed as SHALL / SHOULD statements bound to specific use case profiles.
7. **Non-clinical agent profile (raised by §B.8.4 and §B.8.5).** FAST Identity should decide whether to define a profile (or reuse `Person`, `Device`, or a custom resource pattern) for non-clinical actors that do not fit `Practitioner` — both human administrative delegates and software / AI agents acting on behalf of an organization.
8. **Provenance integration (raised by §B.8.2, §B.8.3, and §B.8.5).** Confirm and document the canonical use of `Provenance` to carry vLEI credential anchors for cross-entity delegation, IT-vendor scenarios, and AI-agent actions (including the multi-agent record needed when a regulated action requires human co-sign on top of an AI-prepared transaction).
9. **AI agent attestation credentials (raised by §B.8.5).** AI agents introduce identity needs that go beyond "who is this and what are they authorized to do" — relying parties may also need to verify *what kind of agent it is*: model identity and version, evaluation results, intended scope of use, oversight requirements, and revocation triggers tied to model updates. FAST Identity should partner with FAST Security and the broader healthcare AI governance community to define a standard pattern for chained agent attestation credentials, and to clarify whether these belong inside the ECR's payload, alongside it as separate ACDC credentials, or in a parallel attestation registry.

### B.10 References

- **GLEIF.** Global Legal Entity Identifier Foundation. https://www.gleif.org
- **ISO 17442-1:2020.** Financial services — Legal entity identifier (LEI).
- **GLEIF vLEI Ecosystem Governance Framework.** https://www.gleif.org/en/vlei
- **KERI.** Key Event Receipt Infrastructure. https://keri.one
- **ACDC.** Authentic Chained Data Containers specification.
- **NIST SP 800-63A.** Digital Identity Guidelines — Enrollment and Identity Proofing (IAL).
- **NIST SP 800-63B.** Digital Identity Guidelines — Authentication and Lifecycle Management (AAL).
- **HL7 FHIR FAST Identity Matching IG (STU3 draft).** https://build.fhir.org/ig/HL7/fhir-identity-matching-ig/branches/stu3/index.html
- **HealthKeri.** Open-source vLEI tooling for healthcare. https://healthkeri.com
- **UDAP.** Unified Data Access Profiles. https://www.udap.org
- **IETF RFC 8615.** Well-Known Uniform Resource Identifiers. https://www.rfc-editor.org/rfc/rfc8615
- **FAST Identity Co-Leads call notes, 9 April 2026.** Internal record (this document responds to action items 10.C and 10.D from that call).
