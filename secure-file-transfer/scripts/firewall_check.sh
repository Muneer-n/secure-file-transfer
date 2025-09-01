#!/usr/bin/env bash
set -euo pipefail

PORT="${1:-22}"
echo "[+] ufw status (if installed)"
sudo ufw status || true

echo
echo "[+] Listening sockets (requires ss or netstat)"
if command -v ss >/dev/null 2>&1; then
  sudo ss -ltnp | grep ":$PORT" || true
elif command -v netstat >/dev/null 2>&1; then
  sudo netstat -ltnp | grep ":$PORT" || true
else
  echo "Neither ss nor netstat found."
fi
