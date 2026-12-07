# 0008 — Travel letter capacity

The owner requested a maximum of ten travel letters (increased from the earlier limit of three). Count every stored trip, including drafts and sealed letters. Existing records above the limit remain accessible. Creating a new record checks the count inside the same SQLite transaction as the insert. Updates to existing records remain possible at or above capacity. Confirming deletion from a letter card’s options menu removes its local trip record and frees capacity.

The collection displays capacity and disables creation at the limit. Opening the new-trip route directly shows the limit and a link to the collection. This supersedes the unlimited trip count in section 1 of the product handoff.

Destination search and location analysis were discussed as possible next improvements. The proposed interaction is to select a named city or region with its country, then optionally connect user-confirmed visit summaries to the letter. A place provider, storage terms, background tracking behavior and consent for any location-derived AI input still need a concrete implementation decision. Movement notification requirements remain tracked in issue #1.
