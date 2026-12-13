---
name: qbs-simplicity-review
description: "Review a proposed or completed change for unnecessary code, dependencies, abstractions and scope while preserving QBS safeguards. Use during planning, code review or before completion."
license: CC-BY-ND-4.0
---

# QBS simplicity review

The goal is the smallest **complete** change, not the fewest lines at the expense of safety.

For every added component, dependency, interface, option or configuration value ask:

1. Is it required by an acceptance criterion or invariant?
2. Does the repository already contain the needed pattern or helper?
3. Can the platform or an installed dependency provide it clearly?
4. Is the abstraction serving more than one real use now?
5. Can it be removed without reducing correctness, testability or operability?

Every changed line should trace to the request, a necessary integration point, a test or cleanup caused by this change. Flag unrelated formatting and refactors. Never simplify away tenant isolation, authorization, validation, accessibility, payment/ledger integrity, idempotency, audit evidence, rollback or useful observability.

Return concrete deletions or replacements first, then residual risks and checks.
