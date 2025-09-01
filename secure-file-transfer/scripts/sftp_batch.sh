#!/usr/bin/env bash
set -euo pipefail

# Usage: sftp_batch.sh <user@host> <port> <batchfile>
HOST="${1:-}"
PORT="${2:-22}"
BATCH="${3:-}"

if [[ -z "$HOST" || -z "$BATCH" ]]; then
  echo "Usage: $0 <user@host> <port> <batchfile>"
  echo "Example batchfile:"
  echo "  put -r ./data /remote/data"
  exit 1
fi

echo "[+] Running SFTP batch on $HOST:$PORT"
sftp -oPort="$PORT" -b "$BATCH" "$HOST"
echo "[✓] Done"
