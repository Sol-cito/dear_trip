# 0013 — Select travel records before reply reading

Date: 2026-12-08
Status: Owner clarification implemented locally; live AI remains disabled.

## Required order

The owner clarified that the contents and presentation of the incoming letter depend on the chosen travel evidence. Therefore the flow is: unlock → select/review photos, video stills and movement records → confirm → provider-specific consent and AI generation → validated reply → read. Record selection is never an activity appended after reading the letter. The original outgoing letter remains unchanged in storage and as a material input; it is not a placeholder for the reply.

## Current implementation

`TripReplyFlowScreen` replaces the original-letter reader at the existing `/trip/:id/open` entry so notification links, countdown completion and collection navigation stay compatible. The screen shows destination, the order of the flow and the record selector. It never renders `letterBody` or a fake incoming reply. Collection/notification/countdown wording reflects the preparation stage.

`MemoryPanel` retains bounded, explicitly requested local suggestions and photo-free access, and adds an explicit switch for including saved movement records. The choice persists across revisits, rescans and no-photo selection. Stopped/withdrawn consent or excluded GPS contributes zero movement records to `ReplyMaterials`; no raw coordinates or location inference are added. Including local GPS is distinct from permission to collect it and from future AI-transfer consent.

Confirming the inputs runs the existing derivative/file checks and local preparation transaction, then navigates to `/trip/:id/prepare`. That page previews the selected media and GPS inclusion and clearly states that live AI is not connected. There is no pretend generation spinner or fabricated reply. Users can return to selection or the collection. Direct preparation links without confirmed inputs return to selection; not-yet-unlocked, draft and deleted trips retain the existing guards. Selection edits invalidate the prior confirmation. `awaiting_media` remains unchanged until a real generation integration is approved.

Schema v6 adds `MemoryDraftRecords.includeMovement` (default true, compatible with the previous local count inclusion). Migration from v5 preserves selections/files but clears preparation timestamps to require review of this choice. Earlier versions create the current table directly and never duplicate the new column. `openedAtUtc` remains the existing capsule-entry acknowledgement used to dismiss its reminder; it neither signals successful generation nor an AI reply being read.

## Boundaries and validation

Firebase, live AI generation, a final reply reader, provider-consent UI and semantic movement summaries are still future work. Actual AI transfer and generation must follow the existing spec gates, and the final reader must accept only a validated persisted reply. No gallery access or AI request is triggered by entering the selection page. Video remains a still image rather than full video/audio analysis.

Verification results are recorded after the focused flow/migration and full regression checks. Physical-device permissions and live provider/store verification are outside these automated checks.

Verified: `flutter gen-l10n`; Drift `dart run build_runner build --delete-conflicting-outputs`; `flutter analyze` with no issues; all 69 `flutter test` cases passed. Added checks cover records before any letter content, GPS inclusion persistence/exclusion/withdrawal, v5→v6 preservation/reconfirmation, guarded preparation links, failure staying at selection, and returning to edit confirmed records. Existing notification, countdown, storage and 200% Korean text-scale checks also passed. Android debug APK and iOS simulator debug builds both passed. Dart format and `git diff --check` were checked after native builds regenerated localization files. No live AI, physical-device permission or store checks were performed.

The single-page selector described above was replaced by the minimal three-step UI in [0014](0014-staged-record-selection.md); the input-confirmation and privacy rules remain unchanged.
