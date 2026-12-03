# Dear Trip — MVP handoff

Version 2.0 — supersedes the NestJS/MySQL handoff. Working title only. Product: You write to your trip. Your trip writes back.

## Start here
1. Open `ui_mockup.html` in a browser or inspect `ui_mockup.png` for the visual target. The HTML is a static design reference, not the Flutter implementation; sample scenery is illustrative only.
2. Copy this folder into a new repository (e.g. `docs/product/`), leaving `AGENTS.md` at the repo root (or merge its rules into existing instructions).
3. Open the repository in Codex, paste `CODEX_START.md`, and implement milestone 1 first. The authoritative product rules are in `MVP_SPEC.md`; `reply.schema.json` defines the AI response contract; `ai_prompt.md` defines generation rules.
4. Milestone 1 is offline and does not require a Firebase project. For M3, use separate Firebase dev/prod projects with AI Logic, App Check and Remote Config; no custom backend, cloud DB or cloud storage. For M4, local billing is lower assurance and per-trip consumables have recovery limitations.
5. Run real-device tests and complete the production launch gates before enabling live AI / paid products.

Files:
- `MVP_SPEC.md`: product, UX, Flutter-only architecture, Firebase AI Logic, storage, localization, security, acceptance criteria, release sequence.
- `ui_mockup.html` / `ui_mockup.png`: nine mobile screen designs, visual tokens and sample content.
- `AGENTS.md`: repo-wide instructions for Codex.
- `CODEX_START.md`: copy-paste execution prompt.
- `FIREBASE_SETUP.md`: dev/prod setup, App Check, quota and release checklist.
- `reply.schema.json` / `ai_prompt.md`: structured AI contract and system prompt.

No app code, store products, live API keys, licensed audio or real user media are included. Prices, working title, initial languages and exact notification cadence are design assumptions, not final user decisions.
