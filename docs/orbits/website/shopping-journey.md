# Storefront and guest purchase

**Status.** Core journey confirmed. CHF 195 is provisional and uniform. URL patterns, shipping/tax policy, exact form fields and receipt serial display remain open.

| Step | Customer experience and acceptance |
| --- | --- |
| Home | Large looping hero with poster, followed by four named collections with price and detail links. Ordinary scrolling. Home, cart and purchase controls work at phone and desktop widths. |
| Collection detail | Show name, original representative media, description, expected variation, CHF unit price, quantity and purchase action. State that the exact design stays a surprise until physical unboxing. |
| Cart | Combine collections and repeat units. Edit quantities, remove lines, handle an empty cart and show totals. Carry the cart into guest checkout. |
| Checkout | Explain the school simulation before data entry. Request only agreed fictional contact/shipping details and a mock payment selection. No card number, expiry or security-code input, real payment, account or shipment. Preserve input on recoverable failure, with labeled field errors. |
| Confirmation | After persistence succeeds, show order reference, lines, quantities, authoritative CHF total, status and simulation notice. Refresh shows the same purchase. Keep all personalized appearance data private throughout the website. |

A proposed starting form uses fictional name, email and address. Reconfirm the exact fields and charges before implementation. Handle a slow or repeated submit with the [order contract](../engineering/order-contract.md). Use keyboard-operable controls, visible focus, alt text, readable contrast and still alternatives to motion.

Private tracking is desirable if capacity allows. Limit it to one order using an unguessable credential or equivalent authorization. A serial or order number alone grants no access. Email is optional and requires controlled demo delivery. Claim an email was sent only when delivery was actually initiated. FAQ, About and ownership cards can be considered after core review.

See [verification](../engineering/verification.md) and [open decisions](../decisions/open-questions.md).
