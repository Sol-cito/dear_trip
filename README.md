# Dear Trip

Flutter iOS/Android app for local-first travel letters. The app now has an offline welcome → trip details → letter → sealed envelope flow. Drafts and sealed letters persist locally in SQLite. Media, AI replies, notifications, export and purchases are **not implemented yet**.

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

The welcome screen leads to trip details, a postcard-style letter editor with a 100-character limit and a sealed D-day envelope. Trip details guide the traveler through destination, departure date, and return date in three steps. The destination uses offline country autocomplete with optional cities, backed by Unicode CLDR country names and the GeoNames cities15000 catalogue. New trips store country codes and optional city IDs and center coordinates; the return-day opening time follows the time the letter is sealed in the trip’s timezone, with movement-based notification design tracked separately in GitHub issue #1. The sealed envelope shows the opening date and time in the trip’s timezone, omitting the zone name. The collection lists local drafts and sealed letters. Tap the card body to continue a draft or view a sealed envelope. The options button in the top corner opens a confirmation dialog before deleting the letter and its trip from local storage. Up to ten travel letters, including drafts, can be stored at once; existing letters remain accessible above that limit. UI text is generated from the locale ARB files. Live AI, billing and MP4 are explicitly disabled. See [the flow decision](docs/decisions/0002-letter-capsule-flow.md) for boundaries and validation.

The app uses white postcards, cobalt ink and a paper-plane stamp across the welcome screen, editor and collection. IBM Plex Sans KR and Nanum Pen Script are bundled for offline use. The letter fills the available page height and uses handwriting for its body. Font licenses are available in Settings. See the [current postcard design](docs/decisions/0007-contemporary-postcards.md).

See [country and city selection](docs/decisions/0009-country-city-destinations.md) for dataset coverage, attribution and the schema migration.
