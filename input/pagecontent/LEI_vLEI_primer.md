
This primer addresses the educational gap identified in the FAST Identity co-leads call of 9 April 2026: implementers and stakeholders need a clear, plain-language explanation of the LEI and vLEI before the profiling guidance will land. It is intentionally written for readers who are familiar with FHIR and healthcare identity, but who have not previously encountered the GLEIF ecosystem.

For the proposed separation between patient identity and practitioner/organization identity, and the relationship of SEDI, ACDC, KERI, and vLEI, see [Practitioner and Organization Identity](practitioner-organization-identity.html). An LEI identifies an eligible legal entity; it is not the personal SEDI identifier or the patient's Golden Identifier. Credential validation and status checks remain necessary.

### A.1 What is an LEI?

The **Legal Entity Identifier (LEI)** is a 20-character alphanumeric code, defined by ISO 17442, that uniquely identifies a legal entity participating in a financial or business transaction. LEIs are issued by Local Operating Units (LOUs) accredited by the **Global Legal Entity Identifier Foundation (GLEIF)**. Each LEI is associated with a public **Level 1 record** (who is who: legal name, jurisdiction, registered address) and a **Level 2 record** (who owns whom: parent and ultimate parent relationships).

In short: an LEI is a *globally unique, openly searchable identifier* for a legal entity. It is portable across industries, jurisdictions, and ecosystems, and it does not depend on any single regulator or trust framework.

### A.2 What is a vLEI?

The **verifiable LEI (vLEI)** is the GLEIF ecosystem's cryptographic, machine-verifiable counterpart to the LEI. Where an LEI is a string in a public registry, a vLEI is a **verifiable credential** that an organization (or a person acting on its behalf) can present. Validation requires appropriate trust, verification material, and sufficiently current status information; whether the issuer must be contacted depends on the verification method and policy.

> **Mental model for a healthcare audience.** A Golden Patient Identifier identifies a patient for matching. An LEI identifies an eligible legal entity, while a vLEI is a verifiable credential containing assertions about that entity or a role associated with it. These serve different subjects and purposes and are not interchangeable. Other identifiers can be associated with an organization when the association is established; they do not automatically become references to a vLEI.

A vLEI rests on two open standards:

- **KERI (Key Event Receipt Infrastructure)** — a self-certifying, decentralized identifier and key-management protocol. KERI separates an entity's cryptographic identifier — an **Autonomic Identifier (AID)** — from any specific registry, ledger, or certificate authority.
- **ACDC (Authentic Chained Data Containers)** — the credential format. ACDCs carry signed claims, can be chained to upstream issuing credentials, and support selective disclosure.

> **What is an AID?** An **AID (Autonomic Identifier)** is a self-certifying identifier used in KERI, for example for a legal entity, QVI, or individual role-holder. A verifier uses the associated **Key Event Log (KEL)** and cryptographic evidence to establish key state and control; the identifier string alone does not prove who is presenting it or bind it to a real-world identity. An AID can remain stable across key rotations, but a verifier must still assess current credential status and trust.

An **Out-Of-Band Introduction (OOBI)** can help a relying party discover KERI verification material. An OOBI is not itself proof of a credential's validity or a substitute for checking credential status. The [profiling page](LEI_vLEI_Profiling.html) describes the vLEI attachment on the LEI identifier; it does not prescribe an OOBI location or a FHIR discovery extension.

Three types of credentials matter for organizational identity:

1. **Legal Entity vLEI Credential** — issued to the legal entity itself. Contains the 20-character LEI plus core identifying attributes (legal name, registered address, the issuing Qualified vLEI Issuer). This is the *organizational* anchor.
2. **Official Organizational Role (OOR) credential** — binds a named individual to the legal entity in a publicly recognized role (e.g., CEO, CFO, Compliance Officer). The role taxonomy is anchored in ISO 5009.
3. **Engagement Context Role (ECR) credential** — binds a named individual to the legal entity for a specific *engagement context* — e.g., "authorized to submit prior authorization requests on behalf of this organization," or "authorized signatory for regulatory filings." ECRs are defined by the issuing organization itself.

The vLEI ecosystem uses a chain of credentials and issuance authority rooted in **GLEIF**, including a **Qualified vLEI Issuer (QVI)**. A relying party verifies the relevant chain, subject, and current status and applies its own trust policy.

### A.3 Why does it matter for healthcare?

Healthcare in the United States identifies organizations through a patchwork of identifiers: NPI (organizational subtype), Tax ID, OIDs, payer-issued IDs, network-issued IDs, and DNS names embedded in X.509 certificates used for TLS and OAuth client authentication. Each works inside its own ecosystem, but none of them simultaneously offers all four of the following properties:

| Property | What it means | Why it matters |
|---|---|---|
| Globally unique | One identifier per legal entity, worldwide | Removes ambiguity in cross-network exchange (TEFCA, CMS Aligned Networks, payer-provider, vendor) |
| Portable | Not bound to one regulator, network, or sector | Lets the same identity work across FHIR APIs, non-FHIR APIs, directories, and OAuth |
| Cryptographically verifiable | Trust does not depend on a directory lookup | Enables zero-trust patterns and offline / asynchronous validation |
| Role-aware | Can carry "who is authorized to do what on behalf of whom" | Supports delegation, purpose-of-use, and accountability |
{: .grid}

The LEI provides the first two. The vLEI adds the second two. Together they directly advance the core FAST objective of building **scalable, reusable infrastructure that enables FHIR exchange at national scale** — a foundational layer that every network, directory, and trust framework can rely on rather than each one inventing its own organizational identity. By pinning organizational identity to a single, globally rooted, cryptographically verifiable anchor, the LEI/vLEI pair lets FAST extend the same exchange infrastructure across FHIR APIs, non-FHIR APIs, directories, OAuth-secured endpoints, and trust frameworks (TEFCA, CMS Aligned Networks, payer-provider, vendor ecosystems) without bespoke per-network identity work. This aligns with the FAST principle of solving foundational interoperability problems *once*, in a way that is reusable and composable, rather than re-solving them inside every implementation guide.

### A.4 How does it compare to existing approaches?

The vLEI does not replace existing identifiers — it *anchors* and *verifies* them. The table below positions the vLEI against the most common organizational identity mechanisms in healthcare today.

| Mechanism | What it identifies | Trust model | Verifiable in transit? | Healthcare gaps it leaves |
|---|---|---|---|---|
| **NPI (Type 2)** | A US healthcare organization | Centralized (NPPES) | No — it is a directory string | US-only; not all org types are eligible; no cryptographic binding |
| **Tax ID / EIN** | A US legal entity for tax purposes | Centralized (IRS) | No | US-only; sensitive (treated like PII in some contexts); no cryptographic binding |
| **OID (root + branch)** | An organization's namespace | Hierarchical (ISO/ITU) | No | Free-form; inconsistent registration; no automated proof of control |
| **DNS / X.509 client cert (UDAP)** | The TLS endpoint or OAuth client | PKI (CA-rooted) | Yes (cert-bound) | Identifies the *endpoint or client*, not the *legal entity*; CA trust is fragmented; revocation is brittle |
| **OAuth client_id** | An OAuth client app | Per-authorization-server | No (string only) | Local to one AS; no global identity meaning |
| **LEI** | A legal entity worldwide | GLEIF + LOU | No (string only) | Identification only — not authentication |
| **vLEI (Legal Entity Credential)** | A legal entity worldwide | GLEIF → QVI chain (KERI/ACDC) | Yes — credential is signed, chain is verifiable | Adoption is early in healthcare; tooling is maturing |
| **vLEI OOR / ECR** | A person + role + organization | Same chain, anchored to Legal Entity vLEI | Yes | Role taxonomy (OOR) is general business; ECR vocabulary for healthcare is emerging |
{: .grid}

The strongest mental model is layered:

- **LEI** answers "*who* is this organization?" (identification)
- **vLEI Legal Entity Credential** answers "*prove* this organization is the one identified by this LEI" (authentication of the legal entity)
- **OOR / ECR** answer "*who is authorized to act on behalf of that organization, in what capacity?*" (delegation and accountability)
- **UDAP / OAuth / TLS** answer "*how* is the request being made over the wire?" (channel and session security)

Existing healthcare patterns continue to work — the LEI/vLEI layer sits *under* them and gives them a common, cryptographically anchored organizational identity to refer to.

#### A.4.1 Durability across trust boundaries and PKI lifecycle events

A particular strength of the vLEI in healthcare is that an organization's verifiable identity remains valid *across* trust boundaries and *through* the lifecycle events that disrupt PKI-based identity today. Three properties matter most:

- **Identity across networks.** A legal entity can use the same LEI and present vLEI evidence in multiple networks, but each network determines whether it accepts the evidence and what additional onboarding or verification it requires.

- **Persistence through certificate rotation and expiry.** An organization's LEI and KERI identifier can remain stable when its TLS certificate or keys change. Certificate-bound registrations and the binding to a client may still need updating; credential validity and status must still be checked.

- **Separate trust mechanisms.** A CA trust change does not by itself change the LEI. It can still affect TLS, access to verification material, and whether a transaction is accepted.

In short: an identifier may persist across certificate changes, but a vLEI credential can expire or be revoked and must be verified.

