---
name: qbs-context-management
description: "Budget agent context and retrieval for long QBS engineering tasks. Use when a task spans many files, sessions or agents, or when context is becoming noisy or expensive."
license: CC-BY-ND-4.0
---

# QBS context management

Keep the working set small without losing decisions or security constraints.

1. Start with the governing instructions, task, acceptance criteria and likely entry points.
2. Retrieve outward in passes: map, targeted files, callers/tests, then wider evidence only if a question remains.
3. Keep a compact ledger of facts, assumptions, decisions, unresolved risks and verification evidence. Link to source paths instead of copying large files.
4. At a phase boundary, write durable state to the spec, plan, task list or handoff before compacting or changing sessions.
5. Keep related implementation and its tests in the same context. Do not compact mid-debug or while a transaction/security invariant is unresolved.

Allocate attention first to trust boundaries, tenant filters, money movement, destructive operations and acceptance criteria. Drop repeated logs, superseded hypotheses and unrelated source. Never persist secrets, client data or proprietary learning outside the current repository.
