# Changelog

All notable QBS Dev Kit changes should be recorded here. Versions follow Semantic Versioning.

## Unreleased

### Changed

- Scaffolding and every template, workflow, image and rule now target .NET 10 (`net10.0`, `dotnet/sdk:10.0`, `dotnet/aspnet:10.0`, `actions/setup-dotnet` `10.0.x`), and the Lambda template uses the `dotnet10` managed runtime, which AWS shipped in January 2026. `dotnet-ef` is pinned to 10.0.16 and the scaffold skill pins NuGet packages to .NET 10-compatible versions so an unpinned `dotnet add package` cannot pull a package that requires a later framework.
- The scaffold skill creates the API with `dotnet new webapi --use-controllers`, matching the controller-based traditional-services pattern the rules describe.
- API docs guidance now covers the .NET 9+ OpenAPI surface: `AddOpenApi()`/`MapOpenApi()` plus Scalar mapped with `.WithEndpointPrefix("/scalar/{documentName}")`, served at `/scalar/v1`.

### Security

- The scaffold skill pins `Microsoft.Bcl.Cryptography` to 10.0.16, the patched version for CVE-2026-128145 (high). `Microsoft.AspNetCore.Authentication.JwtBearer` 10.0.16 still resolves the affected 10.0.2 transitively, so a freshly scaffolded API raised `NU1903` until the pin.

### Fixed

- The generated `Dockerfile` no longer ships the raw `{Project}.API` placeholder: the template uses `{PascalName}.Api` and `scaffold.sh` substitutes it. It also installs `curl`, which the compose healthcheck needs and the ASP.NET runtime image does not include, and copies `*.sln*` because `dotnet new sln` writes a `.slnx` solution file on .NET 10.
- The generated `docker-compose.yml` no longer references a `src/frontend` build context in an api-only scaffold, and no longer sets Redis and Resend variables that a fresh API never reads. The obsolete top-level `version` key is gone.
- The Lambda deploy workflow publishes `{PascalName}.Api`, restores for the `linux-x64` runtime identifier so `dotnet publish --no-restore` resolves, and no longer runs `dotnet restore --locked-mode` without a committed lock file.
- `terraform-plan.yml` and `deploy-frontend-s3.yml` use GitHub OIDC instead of long-lived access keys, so a generated project passes `validate-project-governance.sh`. The GitHub Actions and AWS/Terraform guidance now documents OIDC roles instead of access-key secrets.
- `scaffold.sh` now fails if any `{project}`/`{Project}`/`{PascalName}` placeholder survives substitution in generated files, and writes an OIDC-based `GITHUB_SECRETS.md`.
- `elasticache.tf` no longer sets `at_rest_encryption_enabled` on `aws_elasticache_cluster`, which that resource does not accept, so `terraform validate` failed on every scaffold that enabled Redis. The template now records that at-rest and in-transit encryption need an `aws_elasticache_replication_group` instead.
- The AWS provider is pinned to `~> 6.0`: 5.x does not recognise the `dotnet10` Lambda runtime and rejects the function resource. Validated against provider 6.75.0 on Terraform 1.6.6 and 1.9.8.
- `lambda_api.tf` is `terraform fmt` clean, and `terraform fmt -check -recursive` passes on a freshly generated `infra/terraform`.
- The dependency-review workflow skips on private repositories instead of failing every pull request: the action needs GitHub Advanced Security and otherwise reports "Dependency review is not supported on this repository". The workflow notes how to enable it.
- Dependabot no longer proposes framework-wave major bumps (Microsoft.*, System.*, Npgsql.*, coverlet, xunit, Scalar, Serilog) against a `net10.0` project, so a fresh scaffold is not handed a wave of PRs that conflict with its own package pins. Minor and patch updates stay grouped.

---

## 3.2.0 — 2026-12-13

### Added

- Original QBS skills for systematic debugging, domain modelling, context management, architecture and simplicity review, session handoffs and repository-scoped retrospectives.
- Behavioural eval scenarios for minimal changes, root-cause debugging and skill quality.
- Reproducible upstream provenance with reviewed commit and license observations.
- Opt-in AgentShield evaluation pinned to `ecc-agentshield@1.6.0`, with a scan-only wrapper that requires a separately reviewed local installation.

### Changed

- Global AGENTS, Claude Code, Cursor and GitHub Copilot guidance now share explicit assumptions, reuse-first design, surgical scope and evidence-based completion rules.
- SDD clarification and task phases now include domain interrogation and dependency-aware vertical slices.
- Code review and test guidance now check unjustified complexity, stale completion claims and focused regression evidence.
- Skill evaluation guidance measures correctness and safeguards before token or duration savings.
- Generated-project validation now distinguishes prohibited AWS credential configuration from documentation that explicitly warns against those credentials.

### Security

- AgentShield remains disabled by default: no automatic installation, one-shot execution, hooks, network grants or automatic fixes.
- Retrospectives and context guidance prohibit automatic cross-client learning and sensitive-data persistence.
- Simplicity rules explicitly preserve tenant isolation, authorization, payment integrity, validation, auditability and production approval boundaries.

## 3.1.1 — 2026-10-13

### Added

- `scripts/activate-agentic-runtime.sh` for reproducible maintainer-side `gh-aw` activation.
- Explicit `--approve-reviewed` flow for one-time, human-reviewed safe-update escalations.

### Changed

- Runtime activation now force-pins `gh-aw` v0.91.8 instead of trusting an already-installed extension version.
- Runtime guide now documents human-gated `agent-candidate` → `agent-ready` intake and the hardened preview trust zones.
- Bootstrap/activation commands use `bash scripts/...` and do not depend on executable-bit preservation.

### Security

- Routine CI remains unable to rewrite workflow files; generated `*.lock.yml` activation stays at the authenticated maintainer boundary.
- The activation helper validates generated locks, requires `git`, `gh`, and `jq`, never pushes or merges, and only passes `--approve` when the maintainer explicitly chooses `--approve-reviewed`.
- Preview documentation now makes the trust boundary explicit: PR build scripts receive no AWS credentials and PR-controlled Terraform is not applied with cloud authority.

## 3.1.0 — 2026-10-12

### Added

- Native GitHub Agentic Workflows (`gh-aw`) runtime with a pinned compiler and CI validation.
- `agent-ready` issue-to-draft-PR workflow with protected-file fallback, bounded shell commands and threat detection.
- Structured QBS Agent Task Issue Form that starts work as `agent-candidate` and requires explicit human promotion to `agent-ready`.
- Standard agentic-delivery label bootstrap for candidate/authorization, specialist routing, human review, previews and CI diagnostics.
- Independent read-only agentic PR reviewer.
- CI Doctor workflow that turns novel failed-build evidence into deduplicated diagnostic issues.
- Native per-run LLM evals and deterministic trajectory graders for implementation, review and CI-diagnostic agents.
- Explicit per-run/daily AI Credit budgets and separate threat-detection budgets.
- Weekly/manual agentic telemetry report for AIC spend, model routing, duration, evals and grader metrics.
- Disposable AWS `pr-N` preview environments created via a `preview` label and destroyed on unlabel/PR close.
- Preview Terraform support for `dev` and `pr-N` environments with RDS/Redis disabled by default.
- Extended agent-run schema for model/provider, AIC/token usage, evals, graders, safe outputs and trajectory metrics.
- Reusable CI Doctor template for generated QBS projects.

### Changed

- `qbs.project.yaml` schema moves to version 2 and declares the agentic runtime, telemetry and preview lifecycle.
- Agentic foundation overlay now installs runtime workflows, compiler/validator, telemetry, preview infrastructure, agent-task intake and label bootstrap.
- gh-aw compilation in routine CI is read-only: it validates/exports generated locks but does not receive workflow-rewrite authority; maintainers activate reviewed locks from an authenticated shell.
- Preview delivery is split into trust zones: trusted base-branch Terraform provisions infrastructure, PR code builds/tests without cloud credentials, and a separate publish job receives short-lived preview credentials only after artifacts are built.
- Fresh scaffold previews materialize an S3 backend declaration at runtime when no backend is configured and fail closed for non-S3 backends.
- CODEOWNERS now explicitly protects agentic workflows, issue intake, schemas, runtime templates and governance/bootstrap scripts.
- Dependabot ignores `github/gh-aw-actions/*` generated action pins; those pins are upgraded by updating gh-aw and recompiling.
- Plugin metadata bumped to v3.1.0.

### Security

- Agent-generated code remains draft-only and human-reviewed.
- Candidate issues are not executable until a human explicitly adds `agent-ready`.
- Agentic workflow writes go through gh-aw safe outputs and protected-file controls rather than direct model write permission.
- Routine CI cannot auto-approve gh-aw safe-update escalations and is not granted workflow-file write authority.
- Agent-generated PRs may use an optional GitHub App to mint short-lived credentials; long-lived AWS credentials remain prohibited.
- Preview environments reject fork PR execution, use trusted base-branch Terraform, and never expose AWS OIDC credentials to PR build/package scripts.
- Preview infrastructure uses a separate OIDC role and isolated Terraform workspace/state path.

## 3.0.0 — 2026-10-12

### Added

- QBS specialist agents for planning, architecture, backend, frontend, testing, security, infrastructure, review and release readiness.
- Agent permission and tool-risk policies with explicit human-controlled production boundaries.
- Prompt-injection/untrusted-context policy and default-deny MCP governance.
- Critical agent eval scenarios for tenant isolation, prompt injection and production approval boundaries.
- Agent Plugins 1.0 portable manifest and MCP manifest.
- GitHub Copilot repository/path instructions and native custom-agent profiles.
- Machine-readable `qbs.project.yaml` project contract.
- Agent-run audit JSON schema.
- Agentic foundation overlay and generated-project governance validator.
- GitHub PR evidence template.
- CodeQL v4 and Dependency Review v5 workflow templates pinned to exact commits.
- Approval-gated database migration workflow.
- OpenTelemetry-first observability and agent audit telemetry guidance.
- Agentic delivery architecture guide.

### Changed

- AWS Lambda deployment now uses GitHub OIDC instead of long-lived AWS access keys.
- Application deployment no longer performs EF Core database migration.
- Secret scanning hook now fails closed.
- Project scaffolding skill applies the governed agentic foundation.
- `AGENTS.md`, security policy and README now document trust boundaries, verification loops and human production controls.
- Cursor and Claude plugin metadata bumped to v3.

### Security

- Production deploy, production database migration, destructive infrastructure changes, IAM escalation, production data mutation and production secret rotation are explicitly human-controlled.
- Portable MCP configuration enables no third-party servers by default.
