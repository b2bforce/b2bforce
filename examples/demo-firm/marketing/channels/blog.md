---
fixture: true
channel: blog
platform: blog
url: https://example.com/ferrymark/blog
status: active
content_types: [blog_post]
publish_via: cms
schedule: "One post every second Friday, published only after the review passes"
---

# Channel — Ferrymark blog

## What to publish here

Long-form problem-stage pieces that answer one buyer question from a real
discovery call — cancelled training days, night shifts, the two-person dependency.
Nothing promotional: the blog exists to save the first ten minutes of a discovery
call, not to advertise.

Never here: client figures outside `firm/proof/`, and no output or scrap promises.

## How publishing happens

1. The draft passes `scripts/validate-content-draft.sh`, and the idea file moves to
   `status: generated`.
2. The review passes run, and corrections are made to the draft.
3. `scripts/validate-content-draft.sh --reviewed` exits 0.
4. The founder approves, and the draft is pasted into the CMS.

No scheduling tool — the blog cadence is slow enough to publish by hand.

## Rhythm

One post every second Friday. The draft is ready the day before at the latest. If the
review is not finished by Friday, the slot is skipped; skipping a slot is fine,
rushing one is not.
