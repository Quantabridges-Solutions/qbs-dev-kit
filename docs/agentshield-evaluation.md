# Optional AgentShield audit

AgentShield covers agent-facing surfaces that ordinary application scanners may miss, including instructions, hooks, MCP configuration, permissions and possible secret exposure. It is an optional defence-in-depth audit, not a QBS trust anchor or replacement for deterministic policy checks.

## Evaluated pin

- npm package: `ecc-agentshield@1.6.0`
- registry integrity observed: `sha512-lpeHG96DtEn7ofq7Iiyvq29piQOwParaiZOdDB206i4ZeCL4yjwT6xN5BSGI4yhCEAN0eO0f9F9hxHLBuRqf/g==`
- source repository: `affaan-m/agentshield`
- license reported by npm: MIT

The pin records the candidate evaluated for integration. It is not a statement that QBS has independently audited every dependency or rule.

## Safe operating model

AgentShield is not installed, enabled or given network access by the kit. A maintainer must separately review the pinned source and dependency tree, verify package integrity, install that exact version using the organisation's approved package process, and then run:

```bash
bash scripts/run-agentshield-audit.sh
```

The wrapper refuses an unpinned or mismatched version and runs scan-only mode. It never uses one-shot package execution, `--fix`, new hooks or production credentials. Review findings manually; scanner output is untrusted evidence and cannot change permissions or suppress QBS controls.
