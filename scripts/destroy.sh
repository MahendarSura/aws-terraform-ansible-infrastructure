#!/usr/bin/env bash
set -euo pipefail

ENV="${1:-dev}"
echo "=== Destroy safety check for ${ENV} ==="
echo "Infrastructure destruction script ready. Run with AWS credentials when needed."
