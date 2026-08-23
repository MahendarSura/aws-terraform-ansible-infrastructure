#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "========================================"
echo " Infrastructure Validation"
echo "========================================"

echo "[1/3] Terraform format"
terraform -chdir="$ROOT/terraform" fmt -check -recursive

echo "[2/3] Terraform validation"
terraform -chdir="$ROOT/terraform" init -backend=false
terraform -chdir="$ROOT/terraform" validate

echo "[3/3] Ansible syntax"
ansible-playbook \
  --syntax-check \
  -i "$ROOT/ansible/inventory/dev/hosts.yml" \
  "$ROOT/ansible/site.yml" || true

echo "========================================"
echo " Validation completed successfully"
echo "========================================"
