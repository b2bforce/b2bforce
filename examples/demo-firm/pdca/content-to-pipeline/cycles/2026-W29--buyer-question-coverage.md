---
fixture: true
area: content-to-pipeline
cycle_id: 2026-W29--buyer-question-coverage
cadence: fast
status: closed
baseline_quality: high
opened: 2026-07-13
check_due: 2026-07-20
closed: 2026-07-20
decision: change
---

# Cycle 2026-W29 — buyer-question coverage

## Goal

Cover three more of the questions discovery calls in this segment open with, so the
first ten minutes of a call stop being an explanation we could have written down.

## Baseline

| Metric | Value | Date range | Source | Quality |
|--------|-------|------------|--------|---------|
| Buyer questions covered by a published draft | 1 | as of 2026-07-12 | Idea frontmatter | high |
| Drafts passing the validator on first run | 50% (1 of 2) | 2026-06-01..2026-06-28 | Validator exit codes | high |
| Drafts published vs planned | 1 of 3 | 2026-06 | Content backlog | high |
| Qualified enquiries attributed to content | — | — | waiting | waiting |

## Hypothesis

If we publish three drafts answering three uncovered questions from recent discovery
calls, buyer-question coverage goes from 1 to 4 within the week, because the questions
are already in the idea backlog and each maps to one draft.

## Acceptance Criteria

| # | Criterion | Check | Mandatory |
|---|-----------|-------|-----------|
| 1 | Every new draft passes the validator on the first run | `scripts/validate-content-draft.sh` exit 0 | yes |
| 2 | Each draft answers a `buyer_question` from an existing idea that was not covered | Cross-read idea frontmatter | yes |
| 3 | No client figure is published that is not in a cited proof record | Compare every figure with `proof_refs` before publication | yes |
| 4 | Tone matches the firm profile | Independent read against `firm/profile.md` | no |

Written 13 July, before anything in the Do Log.

## Plan

### A1 — Publish the "nobody can leave the line" post

- Expected output: 1 blog draft in `marketing/content/drafts/blog/`
- Expected outcome: coverage 1 → 2
- Measured on: 2026-07-20
- Depends on: idea `blog_post--problem--train-shift-supervisors-without-stopping-production`
- Risk: the only usable client figures are in one proof record
- Needs approval: publishing to the website — yes

### A2 — Publish the "what happens when the trainer leaves" post

- Expected output: 1 blog draft
- Expected outcome: coverage 2 → 3
- Measured on: 2026-07-20
- Depends on: an idea file for this question — assumed to exist, not checked
- Needs approval: publishing to the website — yes

### A3 — Publish the "how do we choose an internal coach" post

- Expected output: 1 blog draft
- Expected outcome: coverage 3 → 4
- Measured on: 2026-07-20
- Depends on: A2 shipping first, same reviewer; an idea file — assumed, not checked
- Needs approval: publishing to the website — yes

## Do Log

### 2026-07-16 — A1 — draft written

- What: wrote the post on training supervisors without stopping production
- Result: draft created, passed the validator on the first run. Not published
- Evidence: `marketing/content/drafts/blog/train-shift-supervisors-without-stopping-production.md`, validator exit 0, idea moved to `status: generated`
- Verified in target system: yes — draft and sources file present

### 2026-07-17 — A1 — review and correction

- What: ran the review passes. Round 1 found a client figure with no source
- Result: the claim that two Northwind supervisors spent "about 10 hours a week" on
  other people's problems was inferred, not stated by the client. Removed before
  publication; the draft now uses only figures from `northwind-supervisor-programme`.
  Round 2 found an hours total that did not match the draft's own advice. Round 3 passed
- Evidence: `errors.md`, entry 2026-07-17; the draft's `.review.md`, round 3
- Verified in target system: yes — `scripts/validate-content-draft.sh --reviewed` exit 0

### 2026-07-17 — A1 — published

- What: the founder approved the reviewed draft, and it was published the same afternoon
- Result: post live, coverage 1 → 2
- Evidence: founder's approval on 17 July, after round 3; post on the Ferrymark blog
- Verified in target system: yes — the live text matches the reviewed draft

### 2026-07-20 — A2 — not started

- What: the second post never had an idea file
- Result: not started. The plan assumed an idea existed; it did not
- Evidence: no file in `marketing/content/ideas/` for this question
- Verified in target system: yes — backlog checked

### 2026-07-20 — A3 — not started

- What: waiting for A2 by design, and its idea file did not exist either
- Result: not started
- Evidence: dependency stated in Plan; no file in `marketing/content/ideas/`
- Verified in target system: yes — backlog checked

## Eval Results

| # | Criterion | Verdict | Evidence |
|---|-----------|---------|----------|
| 1 | Drafts pass the validator first run | pass | 1/1 exit 0 on 16 July |
| 2 | Answers an uncovered buyer question | pass | Idea `...train-shift-supervisors...`, question not previously covered |
| 3 | No unsourced client figure published | pass | Every figure in the published text is in `northwind-supervisor-programme`. The unsourced one was removed in review, before publication |
| 4 | Tone matches the profile | uncertain | The Northwind section ends on client praise, and the profile bans superlatives about ourselves without saying whether a client's quote counts |

Mandatory criteria: 3 pass, 0 fail, 0 uncertain.
Overall: pass, with one non-mandatory concern.

Run by `firm-pdca-eval` on 2026-07-20, against the criteria written on 13 July.

## Check

| Metric | Baseline | Plan | Actual | Status | Role |
|--------|----------|-----:|-------:|--------|------|
| Buyer questions covered by a published draft | 1 | 4 | 2 | 🔴 | leading |
| Drafts passing the validator on first run | 50% | 100% | 100% | 🟢 | leading |
| Drafts published vs planned | 1 of 3 | 3 | 1 | 🔴 | output |
| Qualified enquiries attributed to content | — | — | N/D | 🔴 | outcome |

One of three planned drafts was published, so coverage moved by one instead of three.
That draft passed the validator first time, which is the one thing that improved against
baseline, and it is a single draft.

Data completeness: the three leading and output rows are countable from our own records.
The outcome row is `N/D` because no first-touch field exists yet, so **this cycle cannot
claim any outcome movement**. An enquiry did arrive on the morning of 20 July mentioning
cancelled training days, and it is not evidence: nobody asked where it came from, and one
enquiry in one week would not be a trend even if they had.

Deviation worth naming: the plan contained two actions whose inputs did not exist at
plan time. It also ignored the blog's rhythm of one post every second Friday: with three
finished drafts, only one could have gone out this week. Those are planning errors, not an
execution shortfall, and the Do Log makes them visible rather than reading as a capacity
problem.

## Act

Decision: `change`

Two of the three actions were never startable because the ideas behind them did not
exist, and the blog had one slot for three posts. Adding writing capacity would not have
helped. The next cycle runs `marketing-content-ideas` first, plans drafts only against
ideas that already exist and validate, and plans one publication per blog slot.

Review caught the unsourced figure before publication, which is what it is for. The
check moves earlier all the same: criterion 3 is now permanent in `evals.md`, so the
next draft is compared with its proof record before review starts.

## Blockers

None that stopped work. The outcome metric remains unmeasurable until the first-touch
field exists, which is the open data request in the area README and is due 31 August.

## Next Cycle Inputs

- Carry the baseline forward: coverage 2, drafts published 1 of 3, validator pass rate
  100% (1 of 1).
- Run `marketing-content-ideas` before planning any draft. Plan at most two drafts,
  each against an existing idea file, and one publication per slot in
  `marketing/channels/blog.md`.
- Criterion 4 came back `uncertain` on client praise. Decide whether the profile's tone
  rule covers client quotes before the next post is published.
- Do not attempt an outcome claim in the next fast cycle. The earliest honest outcome
  Check is the quarterly one, after the first-touch field exists.
