---
name: verify-before-acting
description: Use before a business action that is costly or hard to undo, such as a refund, a payment, a price change, a contract, a production deploy or deleting data, when the user wants it checked with Verdika first.
---

# Verify before acting

1. State the single action, with amounts and targets.
2. List the realistic alternatives. "Do not execute" is added by Verdika.
3. Collect the facts you already have. Pass each one as a separate evidence item with its source. Do not invent facts or sources. If there are none, say that the result will be weak and ask the user for data.
4. Tell the user that the action, the alternatives, the context and the evidence go to Verdika and are analyzed by Google Gemini. Google may use this data to improve its products, and human reviewers may read it. Leave out or mask personal and confidential data. If the check cannot be done without it, stop and tell the user.
5. Call the `verify_decision` tool of the `verdika` server. It can take a minute or more, and each completed analysis uses one verification. If the call times out, look for the result with `list_audit_records` before trying again.
6. Give the verdict first, then the reasons in plain words, then the audit id:
   - `approve`: the evidence supports the action. Go on only if the user already asked you to carry it out.
   - `review`: show what is missing or close, and wait for the user's decision.
   - `block`: do not carry it out. If the reply ranks an alternative higher, show it. If not, give the reason for the block and do not present an alternative as Verdika's.
7. When the user has decided on a `review` or a `block` and the outcome is known, offer to save it with `record_resolution`. Ask whether it was carried out and who decided. Never fill in either yourself.

If the tool is not available or fails, say so and ask the user. Never treat a missing answer as an approval.
