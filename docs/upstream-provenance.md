# Engineering intelligence provenance

QBS Dev Kit v3.2 uses original QBS guidance informed by public engineering-agent projects. No upstream hooks, installers or framework code are vendored or executed.

| Source | Reviewed commit | License observed | QBS adaptation |
|---|---|---|---|
| `mattpocock/skills` | `7dd7987c1ed67ba8703b93955830fc755546ec21` | MIT | Requirements interrogation, domain vocabulary, architecture review, dependency-aware tasks, handoffs and retrospectives |
| `obra/superpowers` | `522986dabe61efd8bee711a6ffe30df679cf6195` | MIT | Root-cause debugging, test-first regression evidence and verification before completion |
| `affaan-m/ECC` | `4adeee6732a12d1540f49a4d50a38ce8c97f9a53` | MIT | Context budgeting and evaluation of an opt-in AgentShield audit |
| `multica-ai/andrej-karpathy-skills` | `2c606141936f1eeef17fa3043a72095b4765b9c2` | No license file observed | High-level ideas only: explicit assumptions, simplicity, surgical scope and verifiable goals; no text or code copied |
| `DietrichGebert/ponytail` | `5cc61361772831d090f2f4c37129580d3be692ff` | MIT | Reuse-first simplicity review and efficiency evaluation, without adopting its framework |

Commit pins make the review reproducible; they do not create automatic update or runtime dependencies. Before importing any upstream artifact in future, re-check its license and provenance and record the copied portions and notices.
