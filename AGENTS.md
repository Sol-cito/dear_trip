# Dear Trip repository instructions

These instructions apply to work anywhere in this repository. Start each new feature or implementation task by reading this file and the relevant sources below. A rebuild or status check does not require rereading every product document unless its result depends on them.

## Source of truth and reading order

1. Read the root `README.md` and the relevant entries in `docs/decisions/` to understand the current implementation. Inspect the actual code and `git status`; decision records describe past choices, not proof that a feature is complete.
2. Before product, UX, architecture, data, AI, export, or billing changes, read `docs/product/MVP_SPEC.md`. It is authoritative over the mockup, old handoff prompts, and sample content. Preserve the distinction between confirmed scope and proposed defaults that need product-owner validation.
3. For screen or visual changes, inspect both `docs/product/ui_mockup.html` and `docs/product/ui_mockup.png`. They are static references; sample scenery, dates, prices, and copy are illustrative. Never ship their sample imagery as user memories.
4. For AI or reply work, also read `docs/product/ai_prompt.md` and `docs/product/reply.schema.json`. For Firebase setup, also read `docs/product/FIREBASE_SETUP.md` and current official SDK documentation.
5. `docs/product/CODEX_START.md` is the original M1 handoff prompt, not a standing instruction to redo M1 or expand a narrower user request. `Dear_Trip_Codex_MVP_v2/` is the preserved original handoff; its files currently match `docs/product/`. Use `docs/product/` for normal work and compare the original only when provenance or divergence matters.
6. Follow any more specific `AGENTS.md` for the directory being edited. If sources conflict, follow the current user request first, then applicable repository instructions; within product materials, `MVP_SPEC.md` takes precedence over examples and older plans. Surface any unresolved material scope or security conflict.

## Product and delivery boundaries

- Build iOS/Android Flutter in milestones. Start with a working offline vertical slice and extend the existing app incrementally. Do not replace it with a speculative full-stack design. Keep domain, data, and UI separate; use typed contracts and injected clock/adapters.
- Product promise: a traveler writes to a destination, seals the letter, later selects actual memories, and receives a fictional destination-personified reply. It is not a travel planner or a real correspondent. Preserve letters and selected media verbatim; never invent trip events, scenery, people, or memories.
- Do not add ads, subscriptions, generated imagery/video, unconsented gallery scanning, login, itineraries, social feed, physical fulfillment, or cloud sync. Do not watermark free or paid output. Standard save/share remains free.
- The source of current milestone status is the code, README, and `docs/decisions/`. As of the letter-flow decision, welcome → trip details → letter → sealed envelope is implemented locally; unlock/media, AI reply, notifications, export, and purchases still need their respective work. Do not describe an unimplemented screen or integration as working.

## Data, AI, and billing safety

- Use Drift/SQLite and app-private files for trip, letter, selected media, reply, and local entitlements. The owner-approved optional gallery flow may enumerate only the travel-date range after a contextual user action: full access, limited access, and denied/text-only paths must all work. Never require full gallery access, scan before unlock, or upload automatically. See `docs/decisions/0012-optional-travel-memories.md`. No upload or AI request before explicit, specific consent. Do not log letter, note, media, reply, or secrets.
- The approved AI path is Firebase AI Logic with App Check and Remote Config, using separate dev/prod projects supplied by the owner. No NestJS, MySQL, custom proxy, Firebase Auth, Firestore, Storage, Functions, or embedded private Gemini key, service-account credential, receipt-verification secret, or debug App Check token. Do not claim zero provider retention or that no technical identifiers leave the device once Firebase is enabled.
- Keep live AI disabled until consent, schema/semantic validation, quotas, App Check, privacy disclosures, and production gates in the spec are verified. Fake replies are allowed only in visibly labeled dev/test paths; never present them as real generation.
- Premium is a one-time per-trip unlock with platform-specific local checks and an atomic local ledger. It is not server verification. Never grant on a fake or unverified successful payment. Keep live purchases and premium advertising disabled until platform, recovery, MP4, store, and release gates pass. Do not silently change the product model.
- A local time capsule is not tamper-proof. Never claim cryptographic locking, guaranteed notification delivery, authoritative purchase recovery, or server-side verification.

## UI, accessibility, and assets

- Localize every production UI string, error, consent message, notification, and accessibility label with Flutter gen-l10n ARB files for all launch locales. Keep user-authored text unchanged when the UI locale changes. Use locale-aware dates, numbers, and store-provided prices.
- Honor safe areas, keyboard, screen readers, 44pt iOS / 48dp Android targets, 200% text scale, high contrast, and reduced motion. For the current app palette, typography, and stationery artwork, follow the current visual direction in `docs/decisions/0007-contemporary-postcards.md`. The product spec governs interaction and privacy.
- Use only assets with verified rights. Do not install proprietary imagery, fonts, or audio without licenses that cover the intended in-app and export uses. No fabricated cover image when the user selects no media.

## Implementation and verification

- Check the installed Flutter/Dart versions and actual dependency APIs before adding packages; prefer maintained compatible versions and commit `pubspec.lock`. Recheck current official docs for platform SDKs, Firebase, stores, and policies when implementing those integrations. Never invent package APIs or provider capabilities.
- Keep changes scoped, preserve existing user work, inspect `git diff`, update the root README when behavior changes, and record material technical decisions in `docs/decisions/`. Do not copy old handoff text into code as if it were implemented behavior.
- Add focused tests for affected state transitions, clock/timezone, storage and sealed-letter privacy. As features arrive, cover reply schema/consent, media bounds, export, and billing invariants. Run `flutter gen-l10n` when ARBs change; run `dart format --output=none --set-exit-if-changed lib test`, `flutter analyze`, and `flutter test` from `apps/mobile`. Run AI adapter/contract checks and iOS/Android build checks when relevant and possible.
- Report exactly which checks and builds ran, failures, and unresolved platform or release requirements. Simulator builds are not physical-device, notification-delivery, App Check, or store-sandbox verification. Never enable live AI or purchases merely because unit tests or a debug build passed.
- Resolve routine choices using the spec and current code. Ask only when a decision materially changes scope or security and the spec does not settle it.
