# W09-D02 — Inspect SSH Settings and Configure Secure Test Access

## Lab Environment
- Client: Linux Mint 22.3 Zena
- Server: Debian GNU/Linux
- Key type: Ed25519
- Dedicated key: ~/.ssh/w09d02_ed25519

## SSH Inspection
- SSH service status: active
- Linux Mint OpenSSH client: 9.6p1
- Debian OpenSSH client: 10.0p2
- PasswordAuthentication: yes
- PubkeyAuthentication: yes
- PermitRootLogin: without-password

## Key-Based Access
- Created a dedicated Ed25519 key pair for this lab.
- Added the public key to the authorized Debian account.
- Existing authorized keys were preserved.
- Successfully tested SSH login using the dedicated key.
- Private key remained on the Linux Mint client.

## Security Review
- Private keys must remain secret and must never be shared.
- A passphrase helps protect a private key if its file is exposed.
- PasswordAuthentication is enabled, so password login remains possible.
- PermitRootLogin without-password prevents root password login but permits configured public-key authentication.
- Before changing SSH settings, keep an existing working session open, test a second session, and preserve a recovery method.

## Changes
- Added the dedicated public key to the lab account.
- No server-wide SSH settings were changed.
