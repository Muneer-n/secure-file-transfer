# About known_hosts

- SSH will record server fingerprints in `~/.ssh/known_hosts`.
- With `StrictHostKeyChecking=accept-new`, first connect auto-accepts new hosts but still protects against changes.
- In CI or ephemeral environments, explicitly manage known_hosts for security.