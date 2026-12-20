# Android release procedure

The release application ID remains `com.medireminder.medi_reminder`. The local upload keystore is stored at `D:\MediReminder-signing\medireminder-release.jks`; `android/key.properties` holds its local signing properties and is ignored by Git. Back up both the keystore and its passwords in a separate secure location; losing the signing key prevents future updates signed with it. Do not upload either file to this repository.

The current certificate fingerprints to register in Firebase are:

- SHA-1: `3A:45:EB:BB:90:C4:C3:12:42:92:8E:DD:7A:B6:15:C8:BD:E1:6F:D5`
- SHA-256: `E1:5F:9C:B4:D1:57:A9:A9:69:0B:09:D8:3D:89:08:D1:B1:BD:00:A9:D8:85:D8:B4:DA:49:86:D3:2C:A3:28:69`

The current Android minimum SDK is 24, inherited from Flutter 3.50's Gradle extension.

Build artifacts with `flutter build apk --release --split-per-abi`, `flutter build apk --release`, and optionally `flutter build appbundle --release`. Inspect the APKs, install on a physical device, and complete `MANUAL_TESTS.md` before publishing. Publish APKs with SHA-256 checksums and update the download link in the README.

Never commit the keystore or `android/key.properties`. Record the Flutter version, build name/number, artifact sizes, and checksums with each release.

## Install an APK on Android

Download the APK that matches the phone. For most current Android phones, choose `MediReminder-1.1.0-arm64-v8a.apk`; use the universal APK if the device architecture is unknown. In Android Settings, allow the browser or file manager to install unknown apps, open the downloaded APK, and accept Android's installation prompts. Install a newer build over the existing app only when it is signed with the same release keystore.

## Signing and version updates

Keep `D:\MediReminder-signing\medireminder-release.jks` and `android/key.properties` on the build machine. Back up the keystore and both passwords in a separate secure location. Never copy either into Git or a public release. Before each release, increase the build number after the `+` in `pubspec.yaml`; increment the version name when preparing a user-facing version. Build and verify the signed APKs using the commands above, then record their sizes and SHA-256 checksums in the GitHub Release notes.
