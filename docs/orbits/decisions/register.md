# Decision register

**Status.** Accepted product and school decisions transcribed from revision 3 on 2026-12-01. They describe the intended baseline. Verified implementation belongs in [status](../STATUS.md).

Each row is a lightweight decision record. Assign the next stable ID. Record status (proposed, accepted or superseded), context and reason, the decision, consequences, affected notes and what it supersedes. For a replacement, add a new record and link the old row to its successor. Record material changes only after team review.

| ID / status | Context and reason | Decision and consequence | Supersedes | Affected note |
| --- | --- | --- | --- | --- |
| D001 Accepted | Collections need recognizable variation that a shopper can understand. | Offer Moon, Terra, Gas Giant and Frozen, with collection and quantity as the only selections. | Larger catalog, hue/base selector and full configurator | [Collections](../product/collections-and-form.md) |
| D002 Accepted | The display should read as a palm-sized planet. | Use a smooth 60 mm glass-covered full display and a low partly transparent unlit dock. Only model the concept. | Larger crystal sphere, separate face panel and glowing stand | [Form](../product/collections-and-form.md) |
| D003 Accepted | The supplied close-up establishes the face. | Animate paired, solid two-color organic eyes with bounded variation, blink, gaze and drift. | Glowing LED eyes and detailed irises | [Blender](../3d/blender-and-media.md) |
| D004 Accepted | Original Blender surfaces and the small time budget favor predictable media. | Build the store around representative pre-renders. Any future live viewer needs approval and an example-only use case. | Required real-time configurator, bake/palette pipeline and scroll-scrub animation | [Media](../3d/blender-and-media.md) |
| D005 Accepted | The physical unboxing is the discovery moment. | Show an ordinary receipt. Keep assigned appearance private on all customer surfaces. | Digital reveal, virtual unboxing and post-order exact preview | [Shopping](../website/shopping-journey.md) |
| D006 Accepted | Purchases need persistent identity even without visual generation. | Save one global serial and collection per unit. Full bounded visual generation remains optional. | Mandatory full backend appearance generator | [Order contract](../engineering/order-contract.md) |
| D007 Accepted | The purchase flow and original visuals take priority. | Keep persistence core. Build protected minimal staff tools only when capacity permits. | Dashboard as a mandatory core feature | [Staff](../admin/staff-workflow.md) |
| D008 Accepted | LU01.A01 requires evidence of team collaboration. | Public BZZ repository, teammate access, real repository Issues and membership in the existing Project. Markdown owns specifications. | Private repository and a separate Markdown task board | [Collaboration](../management/collaboration.md) |
| D009 Accepted | A conventional checkout must be safe for a school demonstration. | Use fictional details and mock payment. Preserve the guest purchase and ordinary receipt. | Format-only real card input fields | [Checkout](../website/shopping-journey.md) |

The submitted proposal was unavailable in the checkout. Compare its wording about the configurator, digital reveal, required visual generation and dashboard with D004–D007. Ask the team and teacher whether a scope amendment is needed. [Open questions](open-questions.md)
