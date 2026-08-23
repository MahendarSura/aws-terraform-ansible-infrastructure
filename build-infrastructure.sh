#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=============================================="
echo " Infrastructure Build Validation"
echo "=============================================="

"$ROOT/scripts/validate.sh"

echo
echo "Infrastructure configuration is valid."
echo "No AWS resources were created by this script."
