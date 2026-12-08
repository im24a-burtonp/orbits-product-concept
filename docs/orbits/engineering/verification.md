# Core verification

**Status.** Acceptance scenarios for future implementation. Record observed results on the relevant issue with the revision, environment, command or manual steps, expected/actual outcome and reviewer.

| Exercise | Passing observation |
| --- | --- |
| Shop as a guest | At phone and desktop widths, home leads through all four detail views to cart. Examples stay representative. |
| Mix and edit items | Two Moon and one Terra subtotal to CHF 585 at CHF 195 each. Change quantity, remove items and check empty-cart behavior. Verify the server's approved charge policy separately. |
| Use the demo checkout | Simulation notice appears before entry. Fictional inputs and mock payment suffice. Errors identify the field and are keyboard reachable. No card credentials enter requests or logs. |
| Confirm and inspect storage | One order, two lines and three units exist. Each has its correct collection and a different global serial. Receipt shows the authoritative total and status. |
| Repeat and interrupt | Double submit, concurrent same-key requests and refresh preserve one purchase. Distinct concurrent orders get different serials. Conflicting key reuse, invalid lines or a failed write never leave a partial order. |
| Restart | After restarting app and database, the receipt and stored unit identities match their original values. |
| Check access and surprise | Another guest cannot retrieve this receipt using a serial or order number. Public requests cannot list orders or update status. Customer data sent to the browser omits any assigned appearance. |
| Disable motion or autoplay | A usable poster and purchase controls remain. Verify alt text, visible focus, contrast, error messages, phone crop, loop seam and transfer size. |
| Optional surfaces | If staff exists, test authorized operations and rejected anonymous reads/writes. If tracking exists, test valid, invalid and unrelated private tokens. |

Use fictional fixtures and sanitized evidence. Follow the [order contract](order-contract.md), [shopping journey](../website/shopping-journey.md) and [demo handoff](architecture-and-delivery.md).
