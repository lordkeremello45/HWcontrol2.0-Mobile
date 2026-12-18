# Architecture

## Scope

HWcontrol2.0 Mobile is an Android companion for desktop HWcontrol2.0. It is a
read-only telemetry client, not a remote-control interface.

## Intended runtime path

```text
Flutter presentation
        |
Feature state and application services
        |
Typed telemetry repository
        |
TLS + per-device authentication (planned)
        |
Desktop Go Bridge (read-only API, planned)
        |
HWcontrol2.0 telemetry engine
```

## Feature boundaries

- `pairing/`: pairing-code entry, expiry, and pairing lifecycle.
- `dashboard/`: overview and connection status.
- `hardware/`: supported sensor presentation.
- `telemetry/`: typed sensor values and update state.
- `devices/`: paired desktop list and revocation UI.
- `settings/`: application preferences and security settings.

## Telemetry contract

The current `TelemetrySnapshot` model accepts a versioned payload with a
collection timestamp and optional sensor readings. Missing, malformed,
non-finite, or out-of-range values remain unavailable. The UI must never
substitute fabricated sample measurements.

The exact wire schema must be agreed with the desktop Bridge before network
integration. The current Dart model is a local foundation, not a claim that
the desktop API already implements this schema.

## Security invariant

The mobile app must not expose fan control, fan curves, performance profiles,
Game Mode toggles, power changes, or arbitrary command execution.

The desktop Bridge must independently enforce this restriction. A mobile UI
restriction is not a security boundary.
