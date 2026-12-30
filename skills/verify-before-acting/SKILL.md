---
name: verify-before-acting
description: Use before a business action that is costly or hard to undo, such as a refund, a payment, a price change, a contract, a production deploy or deleting data, when the user wants it checked with Verdika first.
---

# Verify before acting

1. State the single action you would take, with amounts and targets.
2. Collect the facts you already have. Pass each one as a separate evidence item with its source. Do not invent facts or sources.
3. Tell the user that the action, the context and the evidence are sent to Verdika and analyzed by Google Gemini. If any of it is confidential, ask first.
4. Call the `verify_decision` tool of the `verdika` server with the action, the alternatives, the context and the evidence.
5. Follow the verdict:
   - `approve`: go on, and mention the audit id.
   - `review`: show the reasons and wait for the user's decision.
   - `block`: do not run the action. Show the better alternative and the reasons.
6. When the user decides on a `review` or a `block`, record it with `record_resolution`.

If the tool is not available or fails, say so and ask the user. Never treat a missing answer as an approval.
