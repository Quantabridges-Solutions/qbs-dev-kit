---
name: qbs-session-handoff
description: "Create a durable engineering handoff for another QBS developer or agent. Use when pausing, switching sessions, changing owners, or approaching a context boundary."
license: CC-BY-ND-4.0
---

# QBS session handoff

Create a concise handoff in the relevant spec folder or requested location. Include:

- objective and current status;
- branch and last verified commit;
- confirmed requirements, assumptions and decisions;
- files changed and why;
- tests/checks run with exact outcomes;
- open failures, risks and unanswered questions;
- next smallest task, prerequisites and completion check;
- production, migration, tenant and payment boundaries that remain human-controlled.

Use links and paths instead of pasting source. Do not include secrets, credentials, raw client data or unsupported claims. A successor should be able to resume without rereading the full conversation, but must still verify repository state because a handoff can become stale.
