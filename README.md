# Dear Trip

Flutter iOS/Android app for local-first travel letters. This repository currently contains the project foundation and a runnable navigation shell. Trip creation, sealing, media, AI replies, notifications, export and purchases are **not implemented yet**.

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

## Validate

```sh
cd apps/mobile
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

The app opens a welcome screen, then an empty collection and settings. UI text is generated from eight locale ARB files. Live AI, billing and MP4 are explicitly disabled. See [the implementation decision](docs/decisions/0001-project-foundation.md) for boundaries and the next milestone.
