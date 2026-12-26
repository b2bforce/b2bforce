---
name: marketing-google-ads
description: >-
  Decide whether Google Ads makes sense for one B2B service, then plan the first
  Search campaign or the next run: break-even maths, keywords and negatives, ads,
  tracking test, budget cap, and an approval record in the repo. Use when the user
  asks about Google Ads, paid search, PPC, keywords to bid on, search ad copy, or an
  ad budget. A human builds and launches the campaign; this skill never spends money.
  For results of a campaign that already ran, use marketing-google-ads-review.
license: MIT
metadata:
  version: 1.0.0
  category: marketing
---

# Google Ads — Decide and Prepare a Run

Prepares one Google Search campaign for one service, in files a human can approve. Two
of the three possible outcomes are "not yet" and "no".

Work is organised in **runs**. A run is one approved budget, one period, one setup, and
one question. `marketing-google-ads-review` closes a run and writes down what the firm
learned; the next run has to read that first.

## Why Search, and why narrow

A B2B buyer who types "warehouse safety audit company" has told you the service, the
situation, and that they want a supplier. No other ad format shows intent that plainly,
and a firm that can afford 150 clicks needs to see it. So the first runs use:

- a Search campaign on Google Search only, **one service per campaign**;
- a few narrow themes: service + problem, service + "company/firm/agency", price,
  comparison;
- exact and phrase match, with a negative keyword list from day one;
- Maximize Clicks with a maximum CPC limit, or Manual CPC.

Not at the start: Performance Max, Display, AI Max, or broad match with automated
bidding. They choose searches and placements from conversion data, and a new B2B
campaign has almost none. When they become reasonable: `references/setup.md`, "Later
options".

## Prerequisites

**Brand scope.** In a multi-brand workspace, everything below lives under
`workspace/marketing/ads/google/{brand}/`, and the service, ICP, and proof come from that
brand's home. Rules: Brand Scope Gate in `AGENTS.md`.

Stop and send the user to the right place when one of these is missing:

| Needed | Otherwise |
|--------|-----------|
| `firm/profile.md` and the service file (Firm Context Gate) | `firm-context`, `marketing-service` |
| ICP and persona for that service (ICP Gate) | `marketing-icp` |
| A live page about this one service, with a form or another way to enquire | `marketing-service-page` |
| Someone who answers enquiries within one working day | Fix this first; ads only make the gap more expensive |

The Paid Ads Gate in `AGENTS.md` holds the rules that never bend: a human approves and
launches, spend has a cap, claims come from proof records, no personal data in the repo.

## Read First

1. `workspace/marketing/ads/google/learnings.md`, if it exists. **Before anything else**,
   and before proposing a keyword. Every rule in it with `Status: active` applies.
2. The campaign folder, if this is not the first run: `campaign.md`, `keywords.md`,
   `ads.md`, and the newest file in `runs/`.
3. Service, ICP, persona, and the most specific positioning record.
4. `workspace/firm/proof/` records with `usable_publicly: true`.
5. `workspace/marketing/seo/` for keyword research that already exists.

## Workflow

### 1. Shortlist keywords

The maths needs click prices and search numbers, so pick the searches first: 5–8 keywords
a buyer types when they want to hire (`references/keyword-intent.md`, first two rows of the
intent table). Leave general, high-volume words out, also when they make the numbers look
better. Get searches and bids from Google Keyword Planner, an SEO research file, or
`tool-dataforseo`. No source, no number: write `unknown`, and mark a guess as `assumption`.

### 2. Go / no-go

Follow `references/go-no-go.md`. Ask the user for the inputs. The result is one of:

- `go`: in the expected case a qualified enquiry costs less than the firm's ceiling, there
  are enough searches, and the firm can afford to lose the budget it approves;
- `not_yet`: something fixable is missing (searches, page, tracking, capacity);
- `no_go`: the numbers do not work for this service.

Write it to `campaign.md` in every case, with the date. A later decision for the same
service goes into the same file, above the old one. A recorded `no_go` saves the same
discussion next year.

On `not_yet` and `no_go`, stop here, name what would change the answer, and point to what
fits better: `marketing-content-ideas` when buyers are still asking
questions, `sales-prospecting-sequence` when the firm can list its buyers by name.

### 3. Keywords and negatives

Turn the shortlist into 5–15 keywords in one to three ad groups, with match types and
`status: planned`. Then write the negatives: who else types these words, and which of their
words never appear in a buyer's search? Give each one a reason. Go through the whole
starting list in the reference with the user.

### 4. Ads

Follow `references/ad-copy.md`. One responsive search ad per ad group. Each line states
its claim source: `service`, `proof: {slug}`, or `none`. A number without a source does
not go into an ad.

### 5. Write the run file

`runs/run-{NN}--{slug}.md`, from the template in `references/file-templates.md`, with
`status: planned`. Before launch it holds:

- **Hypothesis**: what we expect, with a number.
- **Decision rules**: what result leads to which decision. Written now, because a rule
  written after the results is an excuse.
- **Budget cap and dates.** Prefer Google's *campaign total budget*: it has an end date,
  and Google does not charge more than the total.

From run 02 on, the run changes **one thing**, named in `change`. A different cap and new
dates do not count. Every active learning gets a sentence in `## Setup`: how it is used,
or why it does not fit this run. The ones used go into `learnings_applied`. If the plan
contradicts an active learning, say so and ask.

### 6. Settings and tracking

Fill `campaign.md` from `references/setup.md`. Google's defaults for a new Search
campaign work against a small, narrow test, so the file lists every setting to change.

Have a human do the tracking test described there: the form arrives with its source, and
Tag Assistant shows the conversion. Record the date and the person in the run file.
Without a passed test there is no launch: a run that cannot count enquiries only buys
clicks.

### 7. Approval

Show the user one summary: service, countries, keywords, negatives, ads, page, cap,
dates, the assumptions behind the maths, and what happens if it brings nothing. Ask for
approval of **budget, keywords, ads, and launch**.

Write `approved_by` and `approved_at` only after that person said yes: a name, or a role
that one person holds, such as `founder`. The approval covers this run only. Money left
over is not carried to the next one, and any later change to those four things needs a
new yes.

```bash
scripts/validate-google-ads.sh
```

Treat a non-zero exit as a hard stop.

### 8. Handover for the launch

Give the human a build list in the order of Google's own screens: settings, keywords in
Google's notation (`"phrase"`, `[exact]`), negatives, ads, assets, budget. They build it,
compare it with the files, and press Publish. When they confirm, set `status: running`
and `launched`, and turn `planned` keywords into `active`.

Tell the user the dates of the weekly checks, 15 minutes each, and who does them. Then
hand over to `marketing-google-ads-review`.

## Files

```text
workspace/marketing/ads/google/
├── learnings.md                 # account level: read before every run
└── {campaign}/                  # one service
    ├── campaign.md              # go/no-go, settings, tracking, stop conditions
    ├── keywords.md              # keywords and negatives; rows are never deleted
    ├── ads.md                   # every ad version; published text is never edited
    └── runs/run-{NN}--{slug}.md # one file per run: plan, results, conclusions
```

Name the campaign after the service and type: `it-support-search`.

## Rules

1. Never publish, enable, or change anything in a Google Ads account, and never enter
   payment details, even when a connected tool allows it.
2. Never state a click price, click rate, or conversion rate as typical. Use the firm's
   own numbers, a dated Keyword Planner export, or a guess marked `assumption`.
3. An enquiry counts when it is **qualified**: it fits the service's fit criteria. Clicks
   and form submissions are steps on the way.
4. Keep failed runs, paused keywords, and old ads. They are what the next run learns from.
5. No names, emails, phone numbers, or click IDs of people who enquired. The
   opportunity folder holds the company.

## Testing Requirements

1. Run it for a service with too few searches; confirm `not_yet` with a reason and no
   run file.
2. Ask it to launch without a tracking test; confirm it refuses.
3. Plan run 02 with two active learnings; confirm that `## Setup` deals with both.
4. Put a 31-character headline in `ads.md`; confirm `scripts/validate-google-ads.sh`
   fails.

## Reference Files

| File | Content |
|------|---------|
| `references/go-no-go.md` | Formulas, worked example, reasons not to advertise |
| `references/keyword-intent.md` | Which searches to buy, which to exclude, match types |
| `references/ad-copy.md` | Character limits, line patterns with examples, claims |
| `references/setup.md` | Google Ads settings, tracking, consent, later options, with links to Google's documentation |
| `references/file-templates.md` | Schemas for all five file types |

## Related Skills

| Skill | When |
|-------|------|
| `marketing-google-ads-review` | During a run (weekly) and after it (results, learnings) |
| `marketing-service-page` | The service has no page of its own |
| `marketing-seo-research` | Keyword volumes; the same research serves both |
| `sales-discovery-brief` | A qualified enquiry becomes an opportunity with `source_ref` |
| `firm-pdca-setup` | Measure ads as one outcome with the `paid_search` metric pack |
