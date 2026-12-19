# ASTRA V9 — private release (v4)

This repository contains the **exact private ASTRA V9 V4 ZIP**, stored as twelve numbered
binary parts because the single archive exceeded the connector transfer limit. All
parts are required. The original private archive includes the supplied five API keys
in its .env. Keep repository private and do not forward it publicly.

## Railway deployment

1. Connect this repository's main branch to Railway.
2. Build from the repository root using the included Dockerfile and railway.json.
   The Dockerfile reconstructs the ZIP, verifies SHA-256, extracts it, and builds the
   original ASTRA project. The archived private .env is removed in the source stage;
   inject provider credentials via Railway Variables (including HM_SECRET and OWNER_NUMBER).
3. Mount a persistent volume at /app/data and set DATA_DIR=/app/data. Keep one replica.
4. Set MD_MEDIA_MB=300 or retain the Dockerfile default. Let Railway supply PORT.
5. Deploy, then pair and test with your WhatsApp account. Actual deployment/pairing has
   not been performed here.

The original release includes the detailed LIVE-API-TEST-REPORT.md. Fish Audio returned
a provider billing error and Neoxr search later hit its quota; these remain account-side.

## Reconstruct the private ZIP locally

Run `sh assemble-astra.sh` in a clone using Linux, macOS with GNU coreutils, WSL or Git Bash.
The script reconstructs the original ASTRA-V9-API-Integrated-PRIVATE.zip and verifies its SHA-256:

`5ca4fce2b20553c26714739a242e193bde97a9c30a8a674d8237bd1dc452748c`

No source contents were modified within the archive. Keep the resulting ZIP private.
