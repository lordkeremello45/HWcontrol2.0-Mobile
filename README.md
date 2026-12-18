# HWcontrol2.0-Mobile

Android companion application for HWcontrol2.0 desktop.

**Status: foundation scaffold.** Pairing, networking, telemetry transport,
secure storage and desktop Bridge integration are not implemented.

## Scope
- Flutter / Dart Android application.
- Read-only PC monitoring.
- Secure pairing with a desktop HWcontrol2.0 installation.
- No fan control, fan curves, profiles, Game Mode or PC setting changes.

## Development
Requires Flutter and Android SDK tooling.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

The Android application ID and release signing setup must be finalized before
Google Play publication. Never commit signing keys or publishing credentials.

## License
Intended license: GPL-3.0-only. The repository's LICENSE file must contain the
complete canonical GPL-3.0 text before the first public release.
