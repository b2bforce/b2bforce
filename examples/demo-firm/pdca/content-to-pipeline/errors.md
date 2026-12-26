---
fixture: true
---

# Errors — content-to-pipeline

Repeated failures and the guard added for each. One entry per pattern, not per
occurrence.

## 2026-07-17 — a client figure appeared in a draft with no proof record behind it

**What happened.** The 16 July draft of the supervisor-training post said that two
experienced supervisors at Northwind spent "about 10 hours a week" on problems other
supervisors brought them. Nobody at the client had said that. It was worked out from a
discovery note that said "about an hour every shift": two people, five shifts each.
Review round 1 found it on 17 July, and it was removed before the post was published.

**Why it got into the draft.** The number was plausible and the arithmetic was right,
which is exactly the failure mode the Proof Gate exists for. The note itself recorded
one manager's impression that nobody had measured.

**Guard.** Acceptance criterion 3 in `evals.md` is now mandatory on every draft: any
client figure has to appear in a `firm/proof/` record listed in `proof_refs`, and the
check runs before the review passes start. The published post uses only figures from
`northwind-supervisor-programme`.

## Open pattern to watch

One of three planned drafts was published in June, and one of three again in 2026-W29.
If it happens a third time the plan is too large rather than the execution too slow, and
the fix belongs in Plan, not in effort.
