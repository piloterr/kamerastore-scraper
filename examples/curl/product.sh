#!/usr/bin/env bash
# Kamerastore Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/kamerastore/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://kamerastore.com/en-eu/products/canon-eos-550d-canon-ef-s-t164371
