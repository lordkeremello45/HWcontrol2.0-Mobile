# Mobile architecture

## Scope
HWcontrol2.0-Mobile is an Android companion for desktop HWcontrol2.0. It is a
read-only telemetry client, not a remote-control interface.

## Intended runtime path
```text
Flutter presentation
        |
Feature state and application services
        |
Typed Bridge client
        |
TLS + per-device authentication
        |
Desktop Go Bridge (read-only API)
        |
HWcontrol2.0 telemetry engine
```

## Feature boundaries
- pairing: pairing-code entry, expiry and pairing lifecycle.
- dashboard: overview and connection status.
- hardware: supported sensor presentation.
- telemetry: typed sensor values and update state.
- devices: paired desktop list and revocation UI.
- settings: app preferences and security settings.

## Non-goals
The mobile app must not expose fan control, fan curves, performance profiles,
Game Mode toggles, power changes, or arbitrary command execution.

The desktop Bridge must independently enforce this restriction. A mobile UI
restriction is not a security boundary.
