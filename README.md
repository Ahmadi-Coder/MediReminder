# MediReminder

MediReminder is a Flutter medicine reminder and management prototype built with Clean Architecture.

## Included screens

- Splash and onboarding
- Sign in, create account, and forgot password
- Dashboard
- Medicine list
- Add and edit medicine
- Medicine details and delete confirmation
- History
- Profile
- Statistics

## Architecture

- `lib/domain`: entities and repository interfaces
- `lib/data`: repository implementations
- `lib/core`: theme and notification service
- `lib/presentation`: provider state and app screens

The Android app can run in demo mode with local data until Firebase is
configured. Chrome requires Firebase Web configuration and stops on a setup
screen rather than silently using demo data.

Authentication is accessed through the `AuthDelegate` interface, with Firebase
and local demo implementations. Firebase supports email/password, Google
sign-in, and password-reset emails; demo mode does not provide remote Google
sign-in or password-reset delivery. The authentication screens include inline
validation, password visibility controls, and a resend cooldown.

## Run

```powershell
flutter pub get
flutter run -d chrome
```

For Android:

```powershell
flutter run
```

## APK download

The Android release APKs are available from the
[MediReminder v1.1.1 GitHub release](https://github.com/Ahmadi-Coder/MediReminder/releases/tag/v1.1.1).
APK files are attached as release assets rather than committed to Git.

The current Android release is version `1.1.1+3`. See [docs/RELEASE.md](docs/RELEASE.md)
for the signing and artifact process, and [docs/MANUAL_TESTS.md](docs/MANUAL_TESTS.md)
for device acceptance checks.

The source currently targets Flutter 3.47 or newer (Dart 3.13 or newer).

## Connect Firebase

1. Create a Firebase project.
2. Enable Email/Password Authentication.
3. Create a Cloud Firestore database.
4. Register an Android app and download its `google-services.json`.
5. To connect Chrome, register a separate **Web app** in the same Firebase
   project. In its Firebase SDK setup instructions, copy the web configuration
   values into `assets/firebase/firebase_web_config.json`. The file should
   contain `apiKey`, `appId`, `messagingSenderId`, `projectId`, and `authDomain`;
   `storageBucket` and `measurementId` are optional. These are Firebase client
   configuration values, not a service-account key.
6. Enable Google as a sign-in provider in Firebase Authentication if you want
   Google sign-in, and add the Chrome host (for local development,
   `localhost`) to Authentication → Settings → Authorized domains.
7. Publish the included `firestore.rules` in Firebase Console → Firestore
   Database → Rules. It restricts each account to its own medicine documents.

For Android, install and run the FlutterFire CLI if you need to regenerate the
native configuration:

```powershell
dart pub global activate flutterfire_cli
flutterfire configure
```

Select Android (and iOS if needed). Chrome reads its configuration from
`assets/firebase/firebase_web_config.json`.

## Alarm and dose history

On Android, the **Taken** alarm action stops the alarm and records that dose in
History. Snoozing or dismissing the notification does not mark a dose as taken.
Firebase accounts save records under `users/{uid}/dose_history`; demo mode saves
them locally on the device. Existing doses dismissed before this update cannot
be added retroactively.

Deleting a medicine removes its upcoming doses from Home and reconciles its
scheduled alarms. The app bundles the Outfit variable font and Poppins weights
locally so typography is consistent offline; their SIL Open Font Licenses are
in `assets/fonts/Outfit-OFL.txt` and `assets/fonts/OFL.txt`.

The Android alarm requires notification and exact-alarm permissions. It rings
and vibrates, can be snoozed for 10 minutes, and schedules up to 30 days of
alarms (capped at 450 pending alarms). Web alarm scheduling is not implemented:
Chrome currently supports the app's Firebase-backed screens and dose history,
but does not ring for scheduled doses or run reminders after the tab is closed.

## Alarm sound settings

Android alarms use bundled, licence-free WAV tones with full volume enforced by
default. Open Profile to select a tone, lower the volume to no less than 50%,
enable fade-in or vibration, and test the sound. Changing these settings
reconciles existing alarms. The `alarm` package also declares the required boot
and foreground service receivers in its Android manifest, so scheduled alarms
are restored after a reboot and Android must be started from the app once to
grant exact-alarm and notification permissions. Battery optimisation and
manufacturer-specific background restrictions can still prevent alarms on some
phones.

## Phase 1 foundation

- Reminder times are stored internally as 24-hour `HH:mm` values. Legacy
  `h:mm AM/PM` values remain readable and are converted on the next save.
- Dashboard greetings follow the device time of day.
- Demo mode starts with neutral, empty profile values until the user enters
  credentials.
- `AuthProvider`, `MedicineProvider`, `DoseHistoryProvider`, and
  `SettingsProvider` separate session, medicine, history, and preference state.
- `AppRoutes` registers startup, authentication, home, medicine, history, and
  profile screens. Edit and detail routes require a `Medicine` argument.
- User-facing interface copy is centralized in `AppStrings`.
- Invalid stored medicine records without an ID, name, dosage, or valid reminder
  time are logged and skipped instead of receiving fabricated values.
- The shared auth shell animates the assembled logo and wordmark into the
  header, reveals the wave and form in sequence, and transitions the same wave
  header between login, account creation, and password reset. Reduced-motion
  settings complete the intro immediately; debug builds include a replay button.
- The Profile screen includes battery restriction guidance for phones that delay
  background reminders. The app does not request special battery permissions.

## Validation

- Web build: `flutter build web --debug`
- Static analysis: `flutter analyze`
- Tests: `flutter test`
- Android debug APK: `flutter build apk --debug`

## Phase 2 core features

- Medicines support daily, every-N-days, selected-weekday, and fixed-course
  schedules with inclusive start and end dates. Existing medicine maps default
  to daily schedules and keep legacy frequency text readable.
- Schedule calculations drive dashboard reminders and Android/iOS alarm dates.
- Dose history records Taken, Missed, and Skipped states. Missed doses are
  detected after a 60-minute grace period, over a seven-day lookback, without
  creating duplicate records.
- Taken doses decrement stock by the configured units per dose. Reversing a
  Taken status restores stock; repeated status updates do not apply stock twice.
- Low stock appears on medicine and dashboard tiles, and one next-morning refill
  notification is scheduled per low-stock episode.
- Local medicine and dose updates use a shared serialized storage transaction;
  Firestore dose and stock updates use a transaction.
