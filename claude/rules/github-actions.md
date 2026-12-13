---
description: GitHub Actions CI/CD — workflow patterns, secrets, and deployment conventions
globs: .github/workflows/*.yml
alwaysApply: false
---

# GitHub Actions Standards

## Standard workflows per SaaS product
| File | Trigger | Purpose |
|------|---------|---------|
| `deploy-api-lambda.yml` | push `src/backend/**` → main | Build, publish, zip, update Lambda |
| `deploy-frontend-s3.yml` | push `src/frontend/**` → main | Build Vite, sync S3, invalidate CF |
| `dotnet-test.yml` | push/PR `src/backend/**` | Restore, build, test |
| `frontend-test.yml` | push/PR `src/frontend/**` | Typecheck + test script |
| `terraform-plan.yml` | push/PR `infra/terraform/**` | fmt, validate, plan |
| `mobile-ios-build.yml` | push `src/mobile/**` → main | EAS iOS build + submit |
| `mobile-android-build.yml` | push `src/mobile/**` → main | EAS Android build + submit |

## Required configuration (set at repo or environment level)
AWS access uses GitHub OIDC and scoped IAM roles. Do not create long-lived
access-key secrets; the kit's governance check rejects workflows that use them.

Variables:
```
AWS_DEPLOY_ROLE_ARN
AWS_PLAN_ROLE_ARN
AWS_FRONTEND_ROLE_ARN
AWS_REGION
LAMBDA_FUNCTION_NAME
FRONTEND_S3_BUCKET
CLOUDFRONT_DISTRIBUTION_ID
VITE_API_URL
```
Secrets:
```
DATABASE_CONNECTION_STRING     # optional — enables the approval-gated migration step
```

## Workflow structure
```yaml
name: Deploy API to AWS Lambda
on:
  push:
    branches: [main]
    paths:
      - 'src/backend/**'
      - '.github/workflows/deploy-api-lambda.yml'
  workflow_dispatch:

permissions:
  contents: read

jobs:
  deploy:
    runs-on: ubuntu-latest
    defaults:
      run:
        working-directory: src/backend
```

## EF Core migration step (Lambda workflow)
```yaml
- name: Apply EF Core migrations
  env:
    ConnectionStrings__DefaultConnection: ${{ secrets.DATABASE_CONNECTION_STRING }}
  run: |
    if [ -z "${ConnectionStrings__DefaultConnection:-}" ]; then
      echo "Skipping — DATABASE_CONNECTION_STRING not set"
      exit 0
    fi
    dotnet tool install --global dotnet-ef --version 10.0.16
    export PATH="$PATH:$HOME/.dotnet/tools"
    dotnet ef database update \
      --project {PascalName}.Infrastructure/{PascalName}.Infrastructure.csproj \
      --startup-project {PascalName}.Api/{PascalName}.Api.csproj
```

## Path filters
- Always add `paths:` filter to avoid unnecessary runs
- Include the workflow file itself in its own path filter

## Mobile builds
- Use EAS (Expo Application Services) via `expo-github-action`
- Requires `EXPO_TOKEN` secret
- Build profiles: `development`, `preview`, `production` in `eas.json`

## Conventions
- Use `actions/checkout@v4`, `actions/setup-dotnet@v4`, `actions/setup-node@v4`
- Cache dependencies (pnpm lockfile, .NET restore)
- Pin `10.0.x` to match the API target framework (`net10.0`); move it with the runtime
