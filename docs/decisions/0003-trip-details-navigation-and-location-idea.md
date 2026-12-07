# 0003 — Trip details controls and navigation

Date: 2026-12-04

## Decision

Per product-owner direction, remove the timezone selector and reply-opening time picker from the trip details page. Keep the device's IANA timezone as an internal value for date validation and the current offline time-capsule calculation. The return-day opening time follows the local time when the traveler confirms sealing. Draft creation uses its current local time as a provisional value. Seal confirmation recalculates and atomically saves the final opening instant with the letter. Same-day trips open at seal confirmation. A nonexistent return-day local time during a DST gap requires a later return date. Movement-based notifications remain in the proposal described below.

Add explicit back navigation from trip details to the screen that opened it, and from the collection to welcome. Letter, sealed envelope, and settings already have back buttons. A new draft can be resumed from the collection if the user leaves the letter screen.

The sealed envelope shows the opening date and local time. The trip’s IANA timezone identifier is used only for the calculation.

The proposed movement-triggered notification behavior is intentionally deferred to GitHub issue #1. Its trigger, background permission model, offline/denied fallback, and relationship to letter opening require product decisions before location access is added. No GPS permission or tracking is introduced by this change.

This owner decision supersedes the details-screen controls described in `docs/product/MVP_SPEC.md` section 3. The rest of the spec remains the implementation baseline until revised.
