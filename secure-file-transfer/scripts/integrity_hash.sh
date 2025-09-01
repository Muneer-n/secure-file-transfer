#!/usr/bin/env bash
set -euo pipefail

# Usage: integrity_hash.sh <path>
TARGET="${1:-}"
if [[ -z "$TARGET" ]]; then
  echo "Usage: $0 <path>"
  exit 1
fi

echo "[+] Computing SHA256 for files under: $TARGET"
find "$TARGET" -type f -print0 | xargs -0 -I{} sh -c 'sha256sum "$1"' _ {}
