# 0012 — Optional automatic travel memories

Date: 2026-12-08
Status: Owner-approved local implementation; live AI and release permission gates pending.

The original-letter-first entry flow described here was superseded by [0013](0013-records-before-reply-reading.md). Unlock now starts record selection, before reply preparation and future reply reading.

## Product decision

The owner wants low-effort selection of travel photos/videos, and accepted optional gallery access rather than forcing it. This supersedes the earlier system-picker-only restriction for this specific flow. Full permission is never a requirement for writing, opening, reading or deleting a letter. No launch prompt or pre-unlock/background scan. Location's previously approved editor gate remains separate.

After unlocking, the original letter remains readable. An explanation and explicit automatic-selection action precede the OS request. Full access queries only travel dates; limited access uses only authorized items; denial/restriction retains a text-only preparation path. Settings can change the scope; the user then rescans. No automatic repeated prompts. Selecting text-only after keeping photos confirms deletion of the saved private copies.

## Local pipeline

- `GalleryAdapter` isolates PhotoKit/MediaStore via pinned `photo_manager` 3.8.2; no original files, audio or media GPS are requested. Android declares read images/videos/selected-visual and legacy read <=32. iOS read-write library authorization is used for reads only, with localized photo-purpose strings. No add-only/write operations.
- Query inclusive trip calendar dates in the trip's fixed timezone, ending exclusively at next midnight, clamped to the injected UTC now. DST uses timezone calendar arithmetic. Imported assets' creation timestamps can be unreliable; date matching is a suggestion, not proof of itinerary or location.
- Inspect at most 120 candidates spread over the whole result ordering. Decode thumbnails in isolates; rank brightness, edge contrast and favorites, remove near perceptual duplicates and iOS-reported screenshots, then prefer temporal diversity. Android screenshot classification is not implemented. Choose at most 12 moments / 5 video stills in chronological order. No scene/face/meaning recognition or semantic AI selection is claimed.
- Cloud-only/unavailable items are skipped; native thumbnail calls have timeouts and failed items are reported through incomplete coverage. No bulk iCloud fetch. Video uses a representative still (first thumbnail frame), never full video/audio analysis. The UI lets users remove suggestions, rescan, or prepare without photos.
- Re-encode a fresh RGB image with `image` 4.5.4, max 768px long side / 180 KiB each / 6 MiB aggregate, stripping EXIF/GPS/ICC. Opaque IDs and JPEG derivatives live in the app-private, backup-excluded Documents subtree. Native temporary media cache is cleared after scans. Originals are never edited/deleted. Revoked library permission stops future queries; voluntarily saved private copies persist until removed or letter deletion.

## Persistence, interruption and deletion

Schema v5 adds `MemoryDraftRecords` (versioned local selection, permission scope, candidate/coverage counts, pending revision and prepared timestamp) and `MemoryCleanupRecords` (durable private-file deletion intents). Existing v1–v4 letters, destination data, notifications and movement consent are preserved; migration never grants gallery permission or seeds media.

Before writing a batch, persist its writing intent and revision. Commit checks letter existence, unlock time, state, current revision, count/type/date bounds and generated paths in one transaction. Deleted letters and superseded scans cannot commit. Cancellation, leaving the page, OS backgrounding after the permission request, permission changes and failures discard partial files. Replace/remove/trip-delete enqueue cleanup atomically. Failed file deletions remain queued; startup recovers abandoned writing batches before new scans. The gallery adapter cannot mutate originals.

`ReplyMaterials` preserves the original letter verbatim and references only kept private derivatives plus an aggregate count of movement samples with current per-letter consent. Stopped/deleted movement records are excluded. No reverse geocoding, itinerary reconstruction, or raw coordinate transfer. Preparing saves a timestamp and keeps `awaiting_media`; it neither generates a reply nor claims the destination has replied. Restart retains saved selections.

## AI and store boundaries

No Firebase SDK/configuration or network-generation adapter was added. No external AI consent is synthesized from gallery permission. Live AI stays false. Provider-specific disclosure, exact reviewed inputs, explicit transmission consent, Firebase AI Logic, App Check, Remote Config, quotas, schema/semantic validation and release gates are still required. Automatic on-device suggestions may later be refined from the reviewed small set through an approved AI call; the full library must never be uploaded.

Broad Android photo/video permissions require Play eligibility/review; this implementation does not guarantee acceptance. Full/limited/denied permissions, partial access changes after Settings/resume, iOS limited access and iCloud behavior, actual media orientation/EXIF stripping, memory pressure, cleanup and backup exclusion need physical-device checks. A denied user must still be able to use the text path.

Primary references checked:

- https://pub.dev/packages/photo_manager/versions/3.8.2
- https://pub.dev/packages/image/versions/4.5.4
- https://developer.android.com/about/versions/14/changes/partial-photo-video-access
- https://developer.apple.com/documentation/photokit/delivering-an-enhanced-privacy-experience-in-your-photos-app
- https://support.google.com/googleplay/android-developer/answer/16935362

Automated and build results are recorded after verification below; simulator builds do not substitute for the above device/release checks.

## Verification

- Flutter 3.29.3 / Dart 3.7.2; `flutter gen-l10n` and Drift `dart run build_runner build --delete-conflicting-outputs` completed.
- `flutter analyze`: no issues. `flutter test`: all 64 tests passed, including the prior movement and notification suite plus 14 new media tests (permissions, DST/date encoding, bounds/dedup/video caps, unavailable media, original-letter preservation, deletion/cancellation/revocation races, private-file recovery, EXIF stripping, v4 migration, text-only UI and Korean 200% text scale).
- Initial tests exposed date-only fields being read in the device timezone, a writing cleanup intent not transitioning to obsolete on conflict, and a provider read during widget disposal. These were corrected and the full suite passed.
- `flutter build apk --debug --no-pub`: passed; `build/app/outputs/flutter-apk/app-debug.apk`.
- `flutter build ios --simulator --debug --no-pub`: passed; `build/ios/iphonesimulator/Runner.app`.
- `plutil -lint ios/Runner/Info.plist` and `git diff --check`: passed. Run Dart format after native builds because Flutter's localization generation rewrites generated Dart files.
- No physical-device gallery permission/media tests, App Check/provider integration, production AI generation, release signing or store review were performed.
