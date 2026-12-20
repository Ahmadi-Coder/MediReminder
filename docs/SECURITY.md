# Security deployment checklist

## Firebase setup

- Restrict the Android API key in Google Cloud Console to Android application ID `com.medireminder.medi_reminder` and the release certificate SHA-1. Restrict browser keys to the production site referrers. Configure APIs to the Firebase services this application uses.
- Register both SHA-1 and SHA-256 fingerprints for the release signing certificate in Firebase Authentication. Download the resulting `google-services.json` into `android/app/` and keep web configuration limited to Firebase's public client configuration fields.
- Enable Firebase App Check enforcement for Firestore and Authentication only after registering Play Integrity for Android and reCAPTCHA v3 for web. The application integration is opt-in with `--dart-define=ENABLE_FIREBASE_APP_CHECK=true`; release web also requires `FIREBASE_APP_CHECK_SITE_KEY`. Use Firebase's debug token only for development and never enforce an unregistered provider.
- Deploy `firestore.rules` with Firebase CLI after reviewing this file. Rules scope medicine and dose-history documents to the authenticated owner and validate document shape. Test against the Firestore emulator before production deployment.

## Repository hygiene

`android/key.properties`, Java keystores, and Firebase service-account JSON files are ignored. Firebase client configuration files are not server credentials, but API restrictions and App Check are still required. Never commit service-account keys, signing passwords, or private keystores.

## Checks still requiring Firebase Console access

The repository cannot enable API restrictions, register signing fingerprints, turn on App Check enforcement, or deploy rules to a Firebase project. Perform those steps in the Firebase and Google Cloud consoles, then validate sign-in, reads, and writes with a release-signed build.
