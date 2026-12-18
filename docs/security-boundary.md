# Security boundary

## Required before pairing ships
- Pairing codes must be high-entropy, short-lived, single-use and rate-limited.
- Pairing must be confirmed locally on the desktop.
- Each mobile installation receives a distinct revocable device identity.
- All remote traffic must use authenticated TLS.
- Credentials must use Android Keystore-backed storage.
- The Bridge must allowlist telemetry endpoints and reject every control route.
- The Bridge must not expose its API publicly by default.
- Logs must never contain pairing codes, tokens or private key material.

## Enforcement
The desktop Go Bridge is the security boundary. Hiding control buttons in the
mobile UI is not sufficient. Unknown methods and all hardware mutation requests
must be rejected server-side.

## Current status
This scaffold has no pairing, networking, secure storage or telemetry transport.
It is not yet a secure connected client.
