# Manual release checks

Run these checks on a physical Android phone with the production Firebase project before publishing a production release:

- Sign in with email and Google, then sign out and sign in again.
- Create, edit, and delete each medicine schedule type. Check alarms after app closure and device reboot.
- Mark doses taken, skipped, and missed. Confirm history filters, statistics, refill alerts, and remaining stock.
- Change Android time zone and cross a daylight-saving transition where applicable. Confirm alarms do not duplicate or disappear.
- Switch between English, Urdu, Arabic, Hindi, Spanish, and French. Check right-to-left layout for Urdu and Arabic and verify notification text.
- Test offline edits and subsequent synchronization. Confirm an account cannot read another account's medicine or dose records.
- Verify notification permission, exact alarm permission, and battery optimization guidance on the device.

These checks are not considered passed until a person completes them on a physical device against the configured Firebase project.
