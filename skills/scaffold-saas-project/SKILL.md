---
name: scaffold-saas-project
description: "Scaffold a governed QBS SaaS project (API + React + Expo + Terraform + agentic delivery controls). Ask ONE question (which components?) unless the user already specified them, then run scripts/scaffold.sh, apply the agentic foundation, and run language toolchains with no further questions. Defaults: .NET 10, React+Vite, Expo, Postgres, eu-west-1, Traditional Services. Use when the user says new project, scaffold, bootstrap, or start a new app."
license: CC-BY-ND-4.0
---

# Scaffold QBS SaaS Project

Read this file fully. Ask the ONE question in Step 1 only if components were not specified. Then run the script and remaining toolchain steps with no further questions.

## Defaults

- AWS region: `eu-west-1` unless the user named another
- Components: `all` if omitted
- .NET: Traditional Services unless they said CQRS / MediatR
- Kit checkout: `QBS_KIT_ROOT` or `~/.config/qbs-dev-kit/kit-root` (written by `install.sh`)
- Production changes remain human-controlled

## Step 1 — components

If the user did **not** already name components, ask once:

> Which components for **{project_name}**? `all` (default) · `api` · `frontend` · `mobile` · `api+frontend` · `api+mobile`

Then continue immediately.

## Step 2 — copy kit files

Run the bundled script from this skill directory:

```bash
SKILL_DIR="$HOME/.cursor/skills/scaffold-saas-project"
# Claude Code: $HOME/.claude/skills/scaffold-saas-project
# Or this skill folder inside the kit checkout: $QBS_KIT_ROOT/skills/scaffold-saas-project

bash "$SKILL_DIR/scripts/scaffold.sh" \
  --name "{project_name}" \
  --components "{all|api|frontend|mobile|api+frontend|api+mobile}" \
  --dotnet "{services|cqrs}" \
  --region "{aws_region}" \
  --out "{project_root}"

bash "$QBS_KIT_ROOT/scripts/apply-agentic-foundation.sh" \
  "{project_root}" "{project_name}" "{services|cqrs}"
```

If the script cannot find the kit, set `QBS_KIT_ROOT` to the qbs-dev-kit checkout and re-run.

The agentic foundation adds specialist agent profiles, permission/tool-risk policies, critical agent eval scenarios, Copilot instructions, an approved MCP policy, `qbs.project.yaml`, CodeQL/dependency-review workflows, and approval-gated database migration.

## Step 3 — language toolchains

PascalCase `{project_name}` → `{PascalName}`. On .NET 10, `dotnet new sln` writes a
`{PascalName}.slnx` solution file; the generated Dockerfile copies `*.sln*`, so both
formats work.

### Backend — if NEED_API

```bash
cd src/backend
dotnet new sln -n {PascalName}
dotnet new webapi       -n {PascalName}.Api            -o {PascalName}.Api --use-controllers
dotnet new classlib     -n {PascalName}.Application    -o {PascalName}.Application
dotnet new classlib     -n {PascalName}.Domain         -o {PascalName}.Domain
dotnet new classlib     -n {PascalName}.Infrastructure -o {PascalName}.Infrastructure
dotnet sln add **/*.csproj
dotnet add {PascalName}.Api/{PascalName}.Api.csproj reference {PascalName}.Application/{PascalName}.Application.csproj
dotnet add {PascalName}.Application/{PascalName}.Application.csproj reference {PascalName}.Domain/{PascalName}.Domain.csproj
dotnet add {PascalName}.Infrastructure/{PascalName}.Infrastructure.csproj reference {PascalName}.Domain/{PascalName}.Domain.csproj
dotnet add {PascalName}.Api/{PascalName}.Api.csproj reference {PascalName}.Infrastructure/{PascalName}.Infrastructure.csproj
# Versions are pinned to the .NET 10 wave: an unpinned `dotnet add package`
# resolves the newest stable release, which can require a later target framework
# and break the build on net10.0.
dotnet add {PascalName}.Infrastructure package Npgsql.EntityFrameworkCore.PostgreSQL --version 10.0.4
dotnet add {PascalName}.Infrastructure package Microsoft.EntityFrameworkCore.Relational --version 10.0.16
dotnet add {PascalName}.Api package Microsoft.EntityFrameworkCore.Design --version 10.0.16
dotnet add {PascalName}.Api package Microsoft.AspNetCore.Authentication.JwtBearer --version 10.0.16
dotnet add {PascalName}.Api package Microsoft.AspNetCore.OpenApi --version 10.0.16
dotnet add {PascalName}.Api package Scalar.AspNetCore --version 3.5.0
dotnet add {PascalName}.Api package StackExchange.Redis --version 3.5.0
# Security: JwtBearer 10.0.16 pulls Microsoft.Bcl.Cryptography 10.0.2, which is
# affected by CVE-2026-128145 (high). Pin the patched 10.0.16 until the framework
# packages move to it on their own.
dotnet add {PascalName}.Api package Microsoft.Bcl.Cryptography --version 10.0.16
cd ../..

API docs: \`AddOpenApi()\`/\`MapOpenApi()\` ship with \`Microsoft.AspNetCore.OpenApi\` on .NET 9+
only. Scalar does not mount at \`/scalar\` on its own, so map it with the document
prefix — \`app.MapScalarApiReference(o => o.WithEndpointPrefix("/scalar/{documentName}"));\`
serves the UI at \`/scalar/v1\`. See \`.claude/rules/dotnet-api.md\`.
```

### Frontend — if NEED_FRONTEND

```bash
cd src/frontend
pnpm create vite@latest . -- --template react-ts
pnpm install
pnpm add -D tailwindcss @tailwindcss/vite
cd ../..
```

Add the Tailwind Vite plugin to `vite.config.ts` and `@import "tailwindcss";` in `src/index.css`.

### Mobile — if NEED_MOBILE

```bash
cd src/mobile
npx create-expo-app@latest . --template blank-typescript
cd ../..
```

## Step 4 — verify governance

```bash
bash "$QBS_KIT_ROOT/scripts/validate-agentic-kit.sh"
```

For the generated project, confirm the following before enabling production delivery:
- GitHub `production` Environment has required reviewers.
- `AWS_DEPLOY_ROLE_ARN`, `AWS_REGION`, and deploy target names are GitHub variables.
- AWS trusts the repository/environment through GitHub OIDC.
- `DATABASE_CONNECTION_STRING` is an environment-scoped secret used only by the manual migration workflow.

## Step 5 — git

```bash
git init
git add .
git commit -m "chore: initial governed project scaffold"
```

Skip if the directory is already a git repo with commits.

## Confirm

List what was created and the verification results. Next steps: fill `.env` from `.env.example`, run local services, configure GitHub environments/OIDC, and keep production side effects behind human approval.
