#!/usr/bin/env bash
set -euo pipefail

# Usage: rsync_sync.sh <local_path> <user@host:/remote/path> [port]
SRC="${1:-}"
DST="${2:-}"
PORT="${3:-22}"
KEY="${SSH_KEY:-$HOME/.ssh/id_rsa}"

if [[ -z "$SRC" || -z "$DST" ]]; then
  echo "Usage: $0 <local_path> <user@host:/remote/path> [port]"
  exit 1
fi

echo "[+] rsync -> $DST (port $PORT)"
rsync -avz --progress -e "ssh -i $KEY -p $PORT -o StrictHostKeyChecking=accept-new" "$SRC" "$DST"
echo "[✓] Done"
