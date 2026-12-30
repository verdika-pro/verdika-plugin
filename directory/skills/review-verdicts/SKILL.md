---
name: review-verdicts
description: Use when the user asks which Verdika verdicts are still open, wants to look up why an action was approved, reviewed or blocked, or wants to record what was finally done.
---

# Review past verdicts

1. Find the records with `list_audit_records`. Use `unresolved_only` for open ones, `verdict` for one type and `action_contains` to search by text. If the reply has `next_before`, there are older ones: say so before giving a total.
2. For the reasons behind one record, call `get_audit_record` with its id.
3. Show a short table: date, action, verdict, reason in plain words, and whether it has a resolution. Put the open `block` and `review` records first.
4. To close one, ask the user what was done and who decided. Then call `record_resolution` with the id, `executed`, `decided_by` and a short `note`. Never fill in these answers yourself.

These tools read and write only the audit log of the signed-in Verdika account. They do not run a new analysis.
