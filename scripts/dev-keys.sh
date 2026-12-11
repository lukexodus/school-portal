#!/usr/bin/env bash
# Generates the JWT keypair the API needs for local use, outside the repositories.
# Never commit these files; keys are configuration, not source (see the postmortem).
set -euo pipefail

dir="$(cd "$(dirname "$0")/.." && pwd)/keys"
mkdir -p "$dir"

if [ -s "$dir/jwt-private.pem" ] && [ -s "$dir/jwt-public.pem" ]; then
  echo "keys already present in $dir"
  exit 0
fi

openssl genrsa -out "$dir/jwt-private.pem" 2048 2>/dev/null
openssl rsa -in "$dir/jwt-private.pem" -pubout -out "$dir/jwt-public.pem" 2>/dev/null
chmod 600 "$dir/jwt-private.pem"
echo "wrote $dir/jwt-private.pem and $dir/jwt-public.pem"
