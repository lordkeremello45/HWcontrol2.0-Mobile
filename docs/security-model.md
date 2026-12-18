# Security Model

This document records requirements, not claims of completed security controls.

## Pairing requirements

- Pairing codes are short-lived, single-use, and rate-limited by the desktop
  Bridge.
- Pairing establishes a unique device identity and a revocable credential.
- Credentials are stored using Android-backed secure storage.
- Revocation on the desktop invalidates the paired device credential.
- Pairing and telemetry traffic use authenticated TLS. The client must not
  silently fall back to plaintext HTTP.
- Secrets, pairing codes, access tokens, and private keys must never be logged.

## Authorization requirements

- Mobile credentials receive telemetry-read permission only.
- The Bridge rejects all control, configuration, shell, and arbitrary-command
  operations for mobile identities.
- Authorization is enforced by the Bridge on every request, not only by the
  Flutter interface.
- Telemetry endpoints return only fields supported by the desktop hardware
  backend.

## Release requirements

- Android signing material and Play publishing credentials are stored only in
  protected CI secrets or an authorized release environment.
- Never commit keystores, passwords, service-account JSON, or signing keys.
- Release artifacts should be checksummed and tested before publication.

## Current status

Pairing, secure storage, TLS pinning/trust policy, authorization, and Bridge
integration are not implemented yet. This file is a requirements baseline.
