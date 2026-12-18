# Android Release Plan

## Distribution targets

- GitHub Releases: APK for direct installation.
- Google Play: signed Android App Bundle (AAB).

## Required before first public release

1. Finalize the permanent Android application ID.
2. Generate and protect the Android upload/signing key.
3. Configure CI secrets without exposing credentials in logs.
4. Build a signed AAB and upload it to an internal testing track.
5. Validate install, launch, upgrade, and uninstall behavior on supported
   Android versions.
6. Complete Play Console app content, privacy policy, Data safety, and target
   API requirements.
7. Publish checksums for GitHub Release APK artifacts.

The repository currently does not contain a generated Android Gradle project.
Release builds are therefore blocked until the Android platform scaffold and
signing configuration are added and validated.
