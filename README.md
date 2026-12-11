# Dear Trip

Flutter iOS/Android app for local-first travel letters. The app now has an offline welcome → trip details → letter → sealed envelope flow. Drafts and sealed letters persist locally in SQLite. Local opening notifications lead to travel-record selection before reply preparation; the original letter is retained privately as an input, not presented as the reply. Optional on-device travel media selection and local reply-material preparation are implemented. AI replies, export and purchases are **not implemented yet**.

## Layout

- `apps/mobile/`: Flutter app, with feature-first screens and `core/` adapters.
- `docs/product/`: authoritative handoff specification, mockup and AI contract.
- `docs/decisions/`: implementation decisions and milestone status.
- `Dear_Trip_Codex_MVP_v2/`: unmodified original handoff retained for reference.

## Run

Use Flutter 3.29.3 / Dart 3.7.2, then:

```sh
cd apps/mobile
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter run
```

The generated localization and Drift files are created by these commands. `pubspec.lock` is committed for reproducible dependency resolution. No Firebase configuration, account, service or API key is needed for this foundation.

## Run from Android Studio

Open **`apps/mobile/`** as the project (not the repository root or `apps/mobile/android/`). The shared **Dear Trip (Flutter)** run configuration targets `lib/main.dart` (Android Studio may also show its generated `main.dart` configuration; either runs the same entry point). Set the Flutter SDK to `/Users/sol/development/flutter` if Android Studio asks.

In Device Manager, start **Dear_Trip_Pixel**, the clean Android emulator prepared for this project. Select it in the device dropdown next to the run configuration, then click **Run ▶**. The first launch can take longer while Gradle builds the app. Hot Reload is available after the debug app starts. The existing Pixel_7 emulator was left unchanged; its internal storage was too full to install this APK.

The current Flutter installation reports some Android SDK licenses unaccepted. Debug building and running on the clean emulator succeeded; accept those licenses yourself through Android Studio or `flutter doctor --android-licenses` if a future SDK operation asks for them.

## Validate

```sh
cd apps/mobile
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

The welcome screen leads to trip details, a postcard-style letter editor with a 100-character limit and a sealed D-day envelope. Trip details guide the traveler through destination, departure date, and return date in three steps. The destination uses offline country autocomplete with optional cities, backed by Unicode CLDR country names and the GeoNames cities15000 catalogue. New trips store country codes and optional city IDs and center coordinates; the return-day opening time follows the time the letter is sealed in the trip’s timezone, with movement-based notification design tracked separately in GitHub issue #1. The sealed envelope shows the opening date and time in the trip’s timezone, omitting the zone name. The collection lists local drafts and sealed letters. Tap the card body to continue a draft, view a sealed envelope, or choose reply records once its opening time arrives. The options button in the top corner opens a confirmation dialog before deleting the letter and its trip from local storage. Up to ten travel letters, including drafts, can be stored at once; existing letters remain accessible above that limit. UI text is generated from the locale ARB files. Live AI, billing and MP4 are explicitly disabled. See [the flow decision](docs/decisions/0002-letter-capsule-flow.md) for boundaries and validation.

The app uses white postcards, cobalt ink and a paper-plane stamp across the welcome screen, editor and collection. IBM Plex Sans KR and Nanum Pen Script are bundled for offline use. The letter fills the available page height and uses handwriting for its body. Font licenses are available in Settings. See the [current postcard design](docs/decisions/0007-contemporary-postcards.md).

See [country and city selection](docs/decisions/0009-country-city-destinations.md) for dataset coverage, attribution and the schema migration.

Opening reminders use device-local notifications (`flutter_local_notifications` 19.4.2), with one reminder per letter at its saved UTC opening instant. The app requests notification permission once on first launch. If permission is still denied when a letter is sealed, it offers “Allow notifications” or “Later”; selecting allow retries the OS request and opens system settings if permission remains blocked. Sealing succeeds even when permission or scheduling fails. Settings include global reminders and hiding the destination; each sealed letter also has its own reminder switch. Deleting or opening a letter cancels its reminder. Startup, foreground return, minute ticks and setting changes reconcile durable SQLite intents with OS registrations; failed operations can be retried.

The sealed envelope shows live hours, minutes and seconds, recalculated from the injected UTC clock every second while foregrounded, with calendar D-day shown for future days. It pauses its UI timer in the background and refreshes immediately on resume. Reaching the opening instant while viewing the envelope opens record selection; a background countdown never marks the letter read or cancels its reminder.

The notification tap opens the matching letter, checks the current clock and handles future, draft and deleted records. Cold-start and running-app notification taps wait for the app to resume and a router frame to be ready before navigation. Record selection is time-gated independently of notification delivery; entering it does not reveal the original letter or a generated reply. No letter body is included in notification content or payload. Android uses inexact alarms and reboot/update receivers; battery policies can delay delivery. Device clock changes can affect a local time capsule. See [the notification decision](docs/decisions/0010-opening-notifications.md) for implementation details and device verification requirements.

Notification verification: automated state, permission, adapter, migration and widget tests; Android debug APK and iOS simulator debug builds. Physical-device delivery, reboot, force-stop and manufacturer battery-policy checks remain release/device checks. D-3/D-1 reminders and GPS notifications remain future work.

### Five-minute notification test (debug builds)

Open Settings and turn on **Developer test · Open 5 minutes after sealing**, then create or resume a draft and seal it. The saved opening instant and its real local notification are set to five minutes after sealing. Allow notifications, leave reminders enabled and put the app in the background to observe delivery. Android's inexact alarms may arrive later than the requested time; this setting cannot guarantee delivery within five minutes.

The switch defaults to off, is session-only and is absent from profile/release builds. It applies only when sealing a new letter; existing sealed letters keep their saved opening instant. A test letter's saved five-minute instant and its OS registration survive an app restart even though the switch resets to off. Turn the switch off to return newly sealed letters to the trip-date schedule.


### Movement consent and local recording

The production entry point now enables location consent at the letter editor. App launch does not request location. Writing requires the in-app disclosure plus foreground/background permission and enabled location services; denied users can still access the collection, access existing unlocked travel records and delete content. Native permission dialogs and the disclosure are localized. If the OS blocks another prompt, use the settings link.

Recording begins only after a consented draft is sealed, ends at the saved opening instant, and uses one shared platform stream for overlapping letters. Coordinates remain in SQLite. Settings and sealed envelopes show record counts and allow confirmed stop/deletion. Existing sealed letters are not tracked retroactively. AI upload, reverse geocoding and movement-derived replies are not implemented.

Android uses a location foreground service with a persistent notification; iOS enables background location updates with Always authorization. This is not an uninterrupted tracker across force-stop, process death or reboot. Open the app to resume an eligible session; OS battery controls can cause gaps. Actual physical-device permissions, delivery, movement, battery and backup behavior still need verification. The mandatory-location product decision also remains subject to store review. See [movement consent and recording](docs/decisions/0011-movement-consent-and-recording.md).

The movement disclosure uses a scrollable explanation with a fixed bottom action area. Permission/settings actions share a single primary button, and the user can return without granting access.

### Choose reply records before reading

The opening instant releases the capsule for **record selection**, rather than revealing a letter. Notification taps, the collection and the countdown enter the same three-step selector: **GPS records → photos/video stills → confirm selection**. Each page focuses on one choice, with a fixed bottom action and back navigation that preserves selections. The final page previews both choices before **Confirm selection**. Confirmation leads to a separate reply-preparation preview at `/trip/:id/prepare`. Actual AI generation and reading follow only when a valid reply is available; they are not implemented yet. The original letter is never rendered as the generated reply. Tap **Choose photos** on the photo page to see the usage explanation, then explicitly agree before suggestions or an OS request begin. Detailed retention, video and incomplete-coverage explanations are in the info sheet; the main pages keep only concise guidance. No gallery prompt or scan happens at startup or while a letter is sealed. Full photo-library permission allows date-bounded selection; limited permission allows selection only from accessible items. Denying permission leaves **Continue without photos** available. Access can be changed in system settings, followed by a rescan. GPS inclusion is persisted separately from collection permission; excluded or withdrawn GPS contributes no summary. Saving reply materials uses the original letter, retained photo/video-still copies and, when chosen, a count of consented movement records; it does not create an AI reply or change the letter to `ready`.

Selection uses on-device sharpness/exposure, perceptual duplicate checks, favorites and time diversity, not AI scene understanding. Up to 120 candidates spread across the date range are examined; at most 12 moments, including at most 5 video stills, are saved. Missing and cloud-only items are skipped with an incomplete-coverage notice. The range uses inclusive trip calendar dates in the saved timezone, bounded by the current instant. This also means the five-minute developer test may find no media if the trip dates are still in the future.

Review thumbnails, remove unwanted moments, rescan or continue without photos. Copies are private JPEGs (max 768px, 180 KiB each, 6 MiB total) with fresh metadata-free RGB buffers; original photos/videos are never edited or deleted. Removing copies, replacing the selection or deleting the letter queues durable file cleanup. Abandoned scan batches are cleaned at startup. Revoking OS library permission stops future library access; explicitly saved private copies remain until removed or the letter is deleted. Native permission explanations and Flutter UI cover all launch languages. See [optional travel memories](docs/decisions/0012-optional-travel-memories.md).

No media, original letter, GPS, or summary is sent to AI by this feature. A future Firebase AI Logic integration must separately obtain provider-specific consent for the exact selected materials and pass all existing production gates. Physical-device full/limited/denied permission, iCloud-only behavior, Android partial-access changes and Play broad-photo-access eligibility still require verification before release.

See [records before reply reading](docs/decisions/0013-records-before-reply-reading.md) for the corrected order, GPS choice and schema v6 migration. Prepared inputs remain editable; changes invalidate their confirmation. Direct preparation links without confirmed inputs return to selection, and future/deleted letters retain their existing route guards. `openedAtUtc` acknowledges entry into an unlocked capsule for reminder cancellation, not AI-reply generation or a read receipt.

The selector uses short animated transitions, disables motion with accessibility settings, supports 200% text and keeps primary actions inside the safe area. See [staged record selection](docs/decisions/0014-staged-record-selection.md). No live AI or new data collection was enabled by this UI change.
