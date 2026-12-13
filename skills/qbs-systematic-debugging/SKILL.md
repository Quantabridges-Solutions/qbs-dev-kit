---
name: qbs-systematic-debugging
description: "Diagnose QBS defects with reproducible evidence and root-cause tracing before changing code. Use for bugs, failing tests, regressions, intermittent failures, build failures, or unexpected production-like behaviour."
license: CC-BY-ND-4.0
---

# QBS systematic debugging

Do not start with a speculative patch.

1. **Reproduce** — record the smallest reliable reproduction, expected result, actual result and environment.
2. **Bound** — identify the first bad boundary: input, tenant context, domain rule, persistence, integration, UI or infrastructure.
3. **Trace** — follow data and control flow backward from the failure. Inspect callers and recent relevant changes.
4. **Hypothesise** — state one falsifiable cause and the observation that would disprove it.
5. **Test the cause** — prefer logs, an existing test, a focused probe or a new failing regression test. Do not weaken a check.
6. **Fix once** — make the smallest change at the earliest shared cause. Preserve validation, authorization, idempotency and error handling.
7. **Verify** — run the reproduction, focused tests and the proportionate wider suite. Check tenant isolation and payment integrity when relevant.

For intermittent failures, compare passing and failing conditions and replace time-based guesses with observable state. After three disproved hypotheses, pause and restate the evidence rather than stacking patches.

Report: root cause, files changed, concise diff summary, commands and outcomes, and a regression checklist.
