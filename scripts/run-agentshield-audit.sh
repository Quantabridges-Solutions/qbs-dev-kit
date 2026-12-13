#!/usr/bin/env bash
set -euo pipefail

readonly EXPECTED_VERSION="1.6.0"

if ! command -v agentshield >/dev/null 2>&1; then
  echo "AgentShield is optional and is not installed by QBS Dev Kit." >&2
  echo "Review docs/agentshield-evaluation.md before installing the exact approved pin." >&2
  exit 2
fi

actual_version="$(agentshield --version 2>/dev/null | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+' | head -1 || true)"
if [[ "$actual_version" != "$EXPECTED_VERSION" ]]; then
  echo "Refusing AgentShield version '${actual_version:-unknown}'; expected $EXPECTED_VERSION." >&2
  exit 3
fi

exec agentshield scan --path .
