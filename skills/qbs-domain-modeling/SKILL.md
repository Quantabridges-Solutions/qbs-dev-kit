---
name: qbs-domain-modeling
description: "Clarify requirements and model QBS SaaS domains before implementation. Use for ambiguous features, new bounded contexts, payment concepts, inconsistent terminology, or changes that need a glossary and invariants."
license: CC-BY-ND-4.0
---

# QBS domain modelling

Interrogate requirements before choosing implementation details.

## Discovery

- Separate confirmed facts, assumptions, decisions and open questions.
- Ask only questions whose answers change behaviour, data, security, scope or acceptance.
- Define actors, commands, state transitions, business events, failure modes and ownership boundaries.
- Record measurable examples, including invalid and cross-tenant cases.

## Model

Maintain `docs/GLOSSARY.md` when a domain has terms that agents or developers could confuse. Each entry states one meaning, important distinctions and the owning context.

For each aggregate or workflow, record:

- tenant ownership and the trusted source of `OrganizationId`;
- identity, lifecycle and legal state transitions;
- invariants that must hold in one transaction;
- idempotency and concurrency behaviour;
- audit, retention and sensitive-data requirements;
- integration boundaries and failure recovery.

In payments, never collapse payment, attempt, authorization, capture, settlement, reversal, refund and dispute into interchangeable terms. Preserve monetary precision, ledger/audit evidence and replay safety.

Feed confirmed requirements into the existing SDD spec and plan. Do not invent product policy to fill a gap.
