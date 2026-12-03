# Firebase AI Logic setup and launch checklist (v2)
This is an implementation checklist, not a provisioned Firebase project. Do not enable live AI in milestone 1. No custom backend.

## Dev setup (M3)
1. Owner creates separate Firebase dev/prod projects and registers actual iOS bundle ID / Android package ID. Confirm Gemini provider availability, billing and privacy terms in target markets. Initial proposal: Gemini Developer API paid tier, stable Flash-class vision model supporting structured output; verify actual model ID.
2. From apps/mobile run FlutterFire CLI configuration with actual project access. Add compatible firebase_core, firebase_ai, firebase_app_check, firebase_remote_config; record versions. Keep app config separate by flavor; no private API key/service account in client. Firebase project config is not a secret.
3. Enable AI Logic via Firebase console; register App Check dev debug token privately for dev only. Production: Play Integrity, App Attest/DeviceCheck fallback as supported; register required app signing details and confirm managed gateway enforcement. Never use debug tokens in prod.
4. Set Remote Config defaults and validation per spec (ai_enabled=false, premium_enabled=false, mp4_enabled=false). Set stable model, limits; enable dev only after test config. A stale/missing config must not enable generation.
5. Build fake adapter tests first, then one real test with synthetic letter and licensed test photo. Verify zero-media and 30-item bounds, nullable cover mapping and response validation for all launch locales. Do not send real user data until consent is implemented.

## Production checklist
- Verify provider data processing terms, region/availability, paid billing, disclosure and consent, no silent transfer. No user travel content in analytics or logs.
- Firebase AI Logic per-user quota and underlying Gemini project quotas configured; verify anonymous client behavior. Configure budget alerts; alerts do not stop charges. Record owner, quota settings and console emergency API disable/revoke steps. Remote Config is cooperative, not a hard cap. App Check is abuse mitigation, not complete defense.
- Test production-signed physical iOS and Android, valid App Check request succeeds; invalid/unregistered requests rejected. Test network failure, blocked response, quota, config kill switch, retry and offline collection.
- Premium separate: verify actual iOS StoreKit 2 and Android local purchase checks, idempotent local transaction ledger, consumption/finish recovery, pre-purchase disclosure and store rules. No authoritative refund/reinstall restoration for per-trip consumed SKU; owner sign-off needed. Keep premium off if checks fail; do not add a server without approval.
- Document emergency procedure, support contact, privacy policy, licenses, store metadata and real-device test results. Enable live AI/premium only when respective gates pass.

Official docs: https://firebase.google.com/docs/ai-logic/production-checklist ; https://firebase.google.com/docs/ai-logic/app-check ; https://firebase.google.com/docs/ai-logic/quotas ; https://firebase.google.com/docs/ai-logic/generate-structured-output ; https://firebase.google.com/docs/ai-logic/solutions/remote-config
