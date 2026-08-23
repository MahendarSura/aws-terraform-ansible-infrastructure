#!/usr/bin/env bash
set -euo pipefail

ENV="${1:-dev}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "=== [1/2] Provisioning AWS Infrastructure (${ENV}) ==="
cd "$ROOT/terraform"
terraform init -backend=false
terraform fmt -check -recursive
terraform validate
echo "Infrastructure validated for ${ENV}."
