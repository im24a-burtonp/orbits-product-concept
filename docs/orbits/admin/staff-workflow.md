# Staff workflow

**Status.** Planned secondary work after reliable orders. Staff authentication technology, first fulfillment status and allowed transitions remain open. The persistent [order contract](../engineering/order-contract.md) applies even if the team defers the dashboard.

One staff member signs in on an unlinked route. Verify the server session and authorization on every list, detail, statistics and status request. Keep credentials outside client code. Logout must end staff access. The store has no customer account flow or link to staff tools.

Show a compact list and details with order reference, date, lines, quantities, total, current status and only the fictional contact/shipping details needed for the demo. Allow staff to apply an agreed simulated transition and see it persist after refresh. The candidate progression is confirmed → processing → shipped → delivered. Decide whether a new order begins at confirmed or processing and whether any steps can be skipped.

Basic statistics start with order count. Units or simulated revenue are possible additions if easily checked against stored orders. Catalog content stays source-controlled. Exclude cancellation, deletion, data reset, advanced CRUD, exports, personalized 3D previews and real logistics.

Verify anonymous reads/writes fail and disallowed transitions leave the order intact. See [verification](../engineering/verification.md).
