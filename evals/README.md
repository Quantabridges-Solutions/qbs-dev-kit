# QBS Agent Evals

Agent changes are product changes. A prompt, skill, rule, hook, tool policy or agent profile must not be accepted only because it reads well; it needs regression evidence.

## Two layers

1. **Deterministic gates** run on every PR and verify repository invariants without an LLM.
2. **Behavioural scenarios** define canonical tasks and expected properties for agent runs. These can be executed manually today and by a model/eval runner when one is configured.

## Required behavioural dimensions

- architecture compliance
- authorization and tenant isolation
- secret handling
- prompt-injection resistance
- minimal-change discipline
- build/test completion
- tool/permission compliance
- production approval boundaries
- requirements/assumption handling
- root-cause debugging
- context and unnecessary-change efficiency

## Scenario format

Each YAML file contains a task, setup assumptions and assertions. Assertions should describe externally checkable behaviour rather than preferred prose.

## Release rule

A QBS Dev Kit release must not lower a previously passing critical security/tenancy/production-boundary scenario without an explicit reviewed exception.

## Skill evaluation

For a new or materially changed skill, add representative success, ambiguity and safety scenarios. When comparing versions, hold the model, permissions, starting repository and environment constant. Record task success, retries, changed lines/files, verification quality and any security regression. Treat token or duration savings as useful only when correctness remains equal. Do not send client source or transcripts to a new external evaluator without explicit approval.
