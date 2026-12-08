# Order creation and private data

**Status.** Business invariants are confirmed. The entity names and implementation techniques below are proposals, subject to the [stack decision](architecture-and-delivery.md).

| Record | Minimum relationship or persisted value |
| --- | --- |
| Order | One order reference, current simulated status, currency, authoritative total and agreed minimal fictional checkout details |
| Line | Parent order, collection, positive bounded quantity and unit price at purchase |
| Unit | Exactly one parent line and its collection, plus a globally unique serial allocated once |

**Create.** Validate an allowed collection, integer quantity and agreed limits, bounded contact fields and permitted mock payment choice. Reject unexpected sensitive inputs without echoing their contents. Look up prices on the server and snapshot exact monetary values (e.g. 19500 CHF minor units at the provisional price). Create order, lines and one unit per quantity in a single transaction. Allocate serials in a database-backed global sequence with a unique constraint. Format at display time as `ORBIT #000001`. Gaps are acceptable. Counting rows is unsafe under simultaneous purchases.

**Retry.** Choose an idempotency key or equivalent. A proposed mechanism stores a unique request key and a fingerprint of the validated purchase alongside the transaction. Repeating an accepted request returns its original receipt. Reject reuse of a key for different input. Handle two simultaneous submissions with the same key through a storage constraint or equivalent synchronization. A failed write leaves no partial purchase.

**Read.** Return the ordinary receipt described in the [shopping journey](../website/shopping-journey.md). Scope access to one guest order. Public APIs must not provide an order list, other guests' details or staff actions. Keep service keys, database credentials and staff sessions server-side. Use HTTPS on a hosted demo, restrict database access, limit public submissions where feasible and log minimal operational data. Exclude actual payment credentials, raw checkout payloads and private access tokens from logs, errors and analytics.

**Optional appearance data.** If approved after core acceptance, persist the final bounded parameters privately with the unit, along with any chosen seed and algorithm version. Preserve them across retries, refreshes, status changes and generator changes. Customer responses, HTML and media URLs must never disclose assigned appearances, seeds or parameters. Visual deduplication serves no requirement.

See [verification scenarios](verification.md) and [staff authorization](../admin/staff-workflow.md).
