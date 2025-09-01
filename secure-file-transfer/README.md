# Secure File Transfer (SCP / SFTP / rsync over SSH)

Battle-tested snippets and small scripts for **moving data securely** between Linux hosts, with integrity checks, resumable uploads, SSH hardening, and quick firewall diagnostics. Mirrors how I handle day-to-day transfers in DevOps.

## Highlights
- `scp` & `sftp` examples with key auth, non-standard ports, and resumes.
- `rsync -e ssh` for efficient, incremental syncs.
- SHA256 integrity verification before/after transfer.
- `ufw`/`ss` checks to confirm port 22 (or custom) is open.
- Opinionated `~/.ssh/config` samples for clean host aliases.

## Quickstart
```bash
# 1) Define your remote in .env or use CLI args
cp .env.example .env

# 2) Send files with scp (resumable) or rsync
bash scripts/scp_send.sh ./data user@1.2.3.4:/remote/data
bash scripts/rsync_sync.sh ./data user@1.2.3.4:/remote/data

# 3) Verify integrity on both sides (SHA256)
bash scripts/integrity_hash.sh ./data
```

## Layout
```
secure-file-transfer/
├─ scripts/
│  ├─ scp_send.sh
│  ├─ sftp_batch.sh
│  ├─ rsync_sync.sh
│  ├─ integrity_hash.sh
│  └─ firewall_check.sh
├─ ssh/
│  ├─ config.sample
│  └─ known_hosts.readme.md
├─ .env.example
├─ README.md
├─ LICENSE
└─ .gitignore
```