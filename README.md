# HWcontrol2.0 Mobile

Android companion application for desktop HWcontrol2.0.

**Current status: foundation scaffold.** The application shell, centralized
theme, telemetry data model, read-only repository interface, and baseline tests
are present. Pairing, network transport, live telemetry, secure credential
storage, and desktop Bridge integration are not implemented yet.

## Product boundary

- Flutter / Dart Android client.
- Read-only hardware monitoring.
- Secure pairing with a desktop HWcontrol2.0 installation (planned).
- No fan control, fan curves, profiles, Game Mode, power changes, or arbitrary
  desktop commands.
- The desktop Go Bridge must enforce read-only authorization independently of
  the mobile UI.

## Repository layout

- `lib/app/`: app shell, theme, and centralized configuration.
- `lib/core/`: shared infrastructure and security primitives.
- `lib/features/`: pairing, dashboard, hardware, telemetry, devices, settings.
- `lib/shared/`: reusable widgets and typed models.
- `test/`: unit and widget tests.
- `docs/`: architecture, security, and release requirements.

## Development

Requires the Flutter stable SDK and Android SDK tooling.

```bash
flutter pub get
flutter analyze --fatal-infos
flutter test
```

The Android Gradle platform project is not committed yet, so Android builds
cannot currently be considered available. The permanent application ID and
release signing setup must be finalized before Google Play publication. Never
commit signing keys, passwords, or publishing credentials.

## Release targets

- GitHub Releases: APK.
- Google Play: signed AAB.

Release automation remains blocked until the Android platform scaffold,
application ID, and protected signing configuration are established.

## License

Licensed under **GNU GPL-3.0-only**. See [LICENSE](LICENSE) for the complete
license text. Third-party dependencies retain their own licenses.
