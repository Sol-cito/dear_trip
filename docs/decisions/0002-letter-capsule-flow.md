# 0002 — Offline letter and envelope flow

Date: 2026-12-04

## Decision

Implement the requested landing-to-envelope journey as a focused offline slice of M1. The welcome CTA creates a local draft after destination, inclusive travel dates, timezone, and opening time are selected. The return date is the capsule D-day; its opening time defaults to 20:00 in the chosen IANA timezone. The user writes the body alone, without storing the display salutation in it. The body is saved to SQLite after 300 ms and on navigation/background. Sealing requires explicit confirmation. Draft updates and seal use conditional SQLite updates, so a late draft save cannot overwrite a sealed letter. The sealed route never renders the body.

Use the bundled `timezone` database and a small native channel to obtain the device's IANA timezone on Android/iOS. The UI offers IANA choices from the bundled timezone database; the actual device timezone remains available even if it is absent from that list. UTC is a test/no-channel fallback. DST gaps are rejected. Dates are counted as calendar days in the trip timezone. The capsule uses local clock time and local SQLite; it is not a tamper-proof lock.

The existing table supports this slice without migration. No AI, picker, notification, or purchase path was enabled. Opening a sealed capsule after D-day and generating a reply are outside this requested flow and remain for the rest of M1/M2/M3.

## Verification

- `flutter gen-l10n`, `dart format lib test`, `flutter analyze`, `flutter test`
- `flutter build apk --debug`, `flutter build ios --simulator --debug`

No physical device, notification delivery, store or Firebase behavior has been checked.
