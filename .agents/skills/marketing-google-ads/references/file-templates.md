# File Templates

Schemas for `workspace/marketing/ads/google/`. Both Google Ads skills use them, and
`scripts/validate-google-ads.sh` reads the keys, headings, and table columns exactly as
written here. A filled example: `examples/demo-firm/marketing/ads/google/`.

General rules:

- Dates are `YYYY-MM-DD`. Money is a plain number (`912.40`), currency in `currency`.
- Percentages in frontmatter are plain numbers: `40` means 40%.
- No `|` inside a table cell; write `/` instead.
- No names, emails, phone numbers, or Google click IDs (`gclid`) anywhere in this folder.
  Remove personal names that appear inside search terms.

## `{campaign}/campaign.md`

```markdown
---
campaign: it-support-search          # equals the folder name; no "--"
status: active                       # draft: nothing launched yet | active: a run is live or next | paused | ended
decision: go                         # go | not_yet | no_go
decided: 2026-03-02
service: it-support
icp: law-firms
persona: managing-partner-law-firm
final_url: https://example.com/it-support-law-firms
page_checked_at: 2026-03-02          # a human read the page as the persona
locations: [Ireland]
language: en
currency: EUR
engagement_value: 14000              # go/no-go inputs; see go-no-go.md
gross_margin: 50
close_rate: 20
acquisition_share: 30
max_cost_per_qualified_enquiry: 420  # value × margin × close rate × share
expected_cpc: 6                      # these three: the expected case of the go/no-go
enquiry_rate: 4
qualified_rate: 50
owner: founder                       # who does the weekly checks
updated: 2026-03-02
---

# Campaign — IT support for law firms

## Go / no-go
Inputs with their sources, both cases (expected and worse), test budget, volume, and the
dated decision with its reason. Mark guesses as `assumption`. A new decision goes on top as
`### 2026-06-01 — go`; the old ones stay below.

## Settings
Every row of the settings table in setup.md with the value chosen, or the reason it
differs.

## Tracking
Conversion action, count setting, hidden fields, the call question, consent banner,
what is not covered.

## Stop conditions
Numbered, with who acts.
```

With `decision: not_yet` or `no_go`, only the frontmatter down to `persona`, `updated`,
and `## Go / no-go` are required, and no run may be planned or running. Closed runs stay.

## `{campaign}/keywords.md`

```markdown
---
campaign: it-support-search
updated: 2026-03-02
---

# Keywords — it-support-search

## Keywords

| Keyword | Match | Ad group | Intent | Searches/month | Top-of-page bid | Source | Status | From | Until |
|---------|-------|----------|--------|---------------:|-----------------|--------|--------|------|-------|
| it support for law firms | phrase | law-firms | hire | 90 | 4.10–9.80 | Keyword Planner 2026-03-01 | active | run-01 | |

## Negative keywords

| Negative | Match | Reason | Source | Added |
|----------|-------|--------|--------|-------|
| jobs | broad | Job seekers | starting list | run-01 |
```

- `Keyword` without brackets or quotes; the `Match` column says `exact`, `phrase`, or
  `broad`.
- `Intent`: `hire`, `situation`, `price`, `compare`, `problem`.
- `Status`: `planned` (in a run that is not live yet), `active`, or `paused`. A row is never deleted; pausing fills `Until` with the
  last run it was used in.
- `Source` of a negative added during or after a run: `search terms, run-01`.

## `{campaign}/ads.md`

```markdown
---
campaign: it-support-search
updated: 2026-03-02
---

# Ads — it-support-search

## law-firms--v1

Ad group: law-firms. First version.

| Field | Text | Chars | Claim source |
|-------|------|------:|--------------|
| Headline (pin 1) | IT Support for Law Firms | 24 | none |
| Headline | Reply Within 1 Hour | 19 | service |
| Headline | Fixed Monthly Fee | 17 | service |
| Description | We look after computers, email and backups for law firms with 10–60 people. | 75 | service |
| Description | Tell us how many people you have and get a fixed monthly price. | 63 | service |
| Path | law-firms | 9 | none |

## assets--v1

| Field | Text | Chars | Claim source |
|-------|------|------:|--------------|
| Sitelink | How We Start | 12 | none |
| Callout | No Long Contracts | 17 | service |
```

- Heading: `{ad group}--v{N}`; shared assets are `assets--v{N}`.
- `Field`: `Headline`, `Description`, `Path`, `Sitelink`, `Sitelink description`,
  `Callout`, `Snippet`. Add `(pin 1)`, `(pin 2)` for pinned lines.
- `Claim source`: `none`, `service`, or `proof: {slug}`.
- Below the heading, one line: the ad group, and from v2 what changed and which learning
  led to it.

## `{campaign}/runs/run-{NN}--{slug}.md`

```markdown
---
run: 01                              # equals the filename; no gaps
campaign: it-support-search
status: planned                      # planned | running | closed | cancelled
change: launch                       # launch | keywords | ads | landing_page | bidding | budget | targeting | imported
learnings_applied: []                # required once a run was closed: [L01, L03]
learnings_added: []                  # filled on close
ads: [law-firms--v1, assets--v1]
budget_type: campaign_total          # campaign_total | average_daily
budget_cap: 900                      # the most this run may spend
currency: EUR
bid_strategy: maximize_clicks        # maximize_clicks | manual_cpc | later: maximize_conversions, target_cpa
max_cpc: 8
tracking_tested_at:                  # end to end, at most 30 days before launch
tracking_tested_by:
approved_by:                         # a person or a role one person holds, never an agent
approved_at:
launched:
planned_end: 2026-04-12
ended:
results_source:                      # google_ads_csv | google_ads_api
results_from:
results_to:
results_exported:
impressions:
clicks:
spend:
conversions:                         # Google's number
enquiries:                           # the firm's number
qualified_enquiries:
decision:                            # maintain | change | scale | stop | observe_longer | ask_owner
closed:
---

# Run 01 — first test

## Hypothesis
If we do X, Y should be Z, because W. One, with a number.

## Decision rules
Written before launch: which result leads to which decision, and what this run is too
small to show.

## Setup
What is live: Google campaign name, countries, keywords (as listed in keywords.md for
this run), ads, page, settings that differ from campaign.md. Then every active learning by
number: how it changed the plan, or why it does not fit.

## Change log
Dated: launch, negatives added, faults fixed, pauses.

## Weekly checks

| Date | Spend to date | Clicks to date | Spend on wrong searches | What was done |
|------|--------------:|---------------:|------------------------:|---------------|

A check that did not happen gets a row with `—` in the number columns.

## Results

### By keyword

| Keyword | Match | Impressions | Clicks | Cost | Avg. CPC | Conversions |
|---------|-------|------------:|-------:|-----:|---------:|------------:|

### By ad

| Ad | Impressions | Clicks | Cost | Avg. CPC | Conversions |
|----|------------:|-------:|-----:|---------:|------------:|

### By search term

| Search term | Keyword | Impressions | Clicks | Cost | Verdict |
|-------------|---------|------------:|-------:|-----:|---------|

### Enquiries

| ID | Date | Keyword | In Google's count | Qualified | Reason | Opportunity |
|----|------|---------|-------------------|-----------|--------|-------------|

## Conclusions

| # | Conclusion | Evidence | Events | Strength | Learning |
|---|------------|----------|-------:|----------|----------|

## Decision
The decision, checked against the rules written before launch.

## Next run
The one change, or why there is no next run.

## Later outcomes
Appended after the run is closed, with dates: enquiries that arrived late, and what became
of the others. The totals above stay as they were on the closing day.
```

- **Totals.** The keyword, ad, and search term tables each add up to the totals in the
  frontmatter. Put any difference in a row of its own: `Not shown by Google` for search
  terms, `Not attributed` elsewhere. No total row.
- **`Verdict`** of a search term: `relevant`, `wrong`, or `unclear`.
- **`Qualified`**: `yes` or `no`, judged against the service's fit criteria.
- **`Events`** and **`Strength`**: the count a conclusion rests on, and `direct`, `weak`,
  `moderate`, or `strong`; defined in `marketing-google-ads-review`,
  `references/evidence.md`. `direct` has `—` as events.
- **Overspending.** If Google charged more than `budget_cap`, record the real number and
  add `overspend_reason:`. The validator then warns instead of failing. Never lower the
  number.
- **`change: imported`** marks a campaign that ran before this process. Only run 01 may use
  it. Approval, tracking test, budget, hypothesis, and decision rules may then stay empty.
- **A closed run is not edited.** Only `## Later outcomes` grows. A mistake is corrected in
  the next run or in `learnings.md`.

## `learnings.md`

One file per account (multi-brand: per brand), read before every run.

```markdown
---
updated: 2026-04-20
---

# Learnings — Google Ads

## L01 — One sentence that is still true out of context

- Status: active                     # active | superseded | disproved
- Strength: direct
- Evidence: it-support-search/run-01, conclusion 1
- Applies to: every campaign for this service
- Rule: what the next run has to do or avoid
- Added: 2026-04-20
```

Numbers are never reused and entries never deleted. When a later run contradicts one, set
its status, and add the run that did it: `- Changed: 2026-06-02, disproved by
it-support-search/run-03`.
