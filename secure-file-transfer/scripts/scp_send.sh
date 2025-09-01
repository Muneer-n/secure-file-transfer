#!/usr/bin/env bash
set -euo pipefail

# Usage: scp_send.sh <local_path> <user@host:/remote/path> [port]
SRC="${1:-}"
DST="${2:-}"
PORT="${3:-22}"
KEY="${SSH_KEY:-$HOME/.ssh/id_rsa}"

if [[ -z "$SRC" || -z "$DST" ]]; then
  echo "Usage: $0 <local_path> <user@host:/remote/path> [port]"
  exit 1
fi

# -C compress, -P port, -i key, -o options (hardened ciphers if needed)
echo "[+] Sending '$SRC' -> '$DST' (port $PORT)"
scp -r -C -P "$PORT" -i "$KEY" -o StrictHostKeyChecking=accept-new "$SRC" "$DST"
echo "[✓] Done"
