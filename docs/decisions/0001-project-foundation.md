# 0001 — Project foundation

Date: 2026-12-03

## Decision

Create a single Flutter app at `apps/mobile` for iOS and Android, with no backend. Preserve the original handoff folder and copy its files to `docs/product/`, leaving `AGENTS.md` at repository root. Use feature-first layout and a separate `core` for theme, clock, localization, config and SQLite storage.

The app shell deliberately labels itself as setup only. It does not display sample trips or a fake successful AI reply. The schema stores only local trip data; future migrations must preserve sealed letter privacy and existing data. Use `SystemClock` behind `AppClock` so tests can inject time. Leave AI, premium and MP4 feature flags off until their release gates pass.

## Toolchain and packages

- Flutter 3.29.3, Dart 3.7.2.
- flutter_riverpod 2.6.1, go_router 17.0.0, drift/drift_dev 2.24.0, build_runner 2.4.15.
- path_provider 2.1.5, sqlite3_flutter_libs 0.5.42, intl 0.19.0 (Flutter SDK pin), uuid 4.6.0, characters 1.4.0, shared_preferences 2.5.3, share_plus 12.0.2.
- See `apps/mobile/pubspec.lock` for every resolved version. Riverpod 3.3.2 with Drift code generation could not resolve against this Flutter SDK's pinned test packages, so Riverpod and Drift were set to compatible versions.
- Android plugin build uses NDK 27.0.12077973 and Kotlin Gradle plugin 2.2.0, required by the resolved native dependencies (including `share_plus` 12.0.2).

## Next milestone

Implement the full offline vertical slice in `CODEX_START.md`: draft and sealed state machine, timezone-aware unlock, trip screens, debug-only reply fixture, local postcard rendering and free standard export. Add tests for persistence, sealed guards, clock/timezone transitions, zero-media path and export. Then proceed to native media and notifications, managed AI, and billing in separate milestones.

No native device, store, Firebase or production integration is claimed by this foundation.

## Validation on 2026-12-03

- `flutter gen-l10n`: passed after adding base Portuguese and Chinese fallback ARBs.
- `dart run build_runner build --delete-conflicting-outputs`: passed.
- `dart format lib test`, `flutter analyze`, `flutter test`: passed; one welcome screen widget test.
- `flutter build ios --simulator --debug`: passed, produced `Runner.app`.
- `flutter build apk --debug`: passed after aligning NDK and Kotlin plugin versions, produced `app-debug.apk`.
- `flutter doctor -v`: Android SDK licenses are not fully accepted; physical device and release builds were not checked.
