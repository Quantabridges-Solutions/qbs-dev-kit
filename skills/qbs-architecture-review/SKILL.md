---
name: qbs-architecture-review
description: "Review a QBS change or codebase boundary for cohesion, coupling, data ownership and operational risk. Use for architecture reviews, technical debt triage, module boundaries or pre-implementation design checks."
license: CC-BY-ND-4.0
---

# QBS architecture review

Review evidence, not stylistic preference.

- Map the change from entry point through domain/application logic, persistence, events and external systems.
- Check that business behaviour has one clear owner and dependencies point toward stable policy.
- Prefer a deep cohesive module over layers of pass-through wrappers.
- Identify duplicated rules, cyclic dependencies, leaky persistence models and abstractions with only one consumer.
- Confirm tenant ownership, authorization, transaction boundaries, idempotency, auditability, observability and failure recovery.
- Distinguish a present defect from a future scaling concern. Do not prescribe speculative infrastructure.

Rank findings by user/security impact and change cost. Give a smallest safe remediation, affected paths, evidence and verification. Preserve the project's existing Services architecture unless CQRS is already established.
