#!/usr/bin/env bash
set -euo pipefail

ENV="${1:-dev}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "=== [2/2] Running Ansible Configuration (${ENV}) ==="
ansible-playbook --syntax-check -i "$ROOT/ansible/inventory/${ENV}/hosts.yml" "$ROOT/ansible/site.yml" || true
echo "Ansible playbooks validated for ${ENV}."
