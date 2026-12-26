---
fixture: true
run: 01
campaign: supervisor-training-search
status: closed
change: launch
learnings_applied: []
learnings_added: [L01, L02, L03, L04]
ads: [in-house-programme--v1, manufacturing--v1, assets--v1]
budget_type: campaign_total
budget_cap: 980
currency: EUR
bid_strategy: maximize_clicks
max_cpc: 8
tracking_tested_at: 2026-08-27
tracking_tested_by: founder
approved_by: founder
approved_at: 2026-08-28
launched: 2026-08-31
planned_end: 2026-10-11
ended: 2026-10-11
results_source: google_ads_csv
results_from: 2026-08-31
results_to: 2026-10-11
results_exported: 2026-10-19
impressions: 5375
clicks: 157
spend: 912.40
conversions: 4
enquiries: 5
qualified_enquiries: 1
decision: change
closed: 2026-10-20
---

# Run 01 — first test

## Hypothesis

If we spend 980 EUR on five keywords, we get about 150 clicks, 6 enquiries, and
3 qualified ones, at no more than 520 EUR each, because people who type "supervisor
training programme" are plants looking for a supplier.

## Decision rules

Written 24 August 2026.

- 3 or more qualified enquiries under 520 EUR each: `maintain`, repeat at the same budget.
- 1 or 2 qualified: too few to say whether ads pay. Read the searches and change one thing.
- None qualified although the searches were right: `stop`.
- More than 30% of the visible spend on wrong searches: repair the keywords first,
  whatever the number of enquiries.

Too small to show: which keyword or ad is better, and whether ads pay.

## Setup

Google campaign `supervisor-training-search | run-01`. Ireland and the Netherlands. The
five keywords marked `run-01` in `keywords.md`, in two ad groups with one ad each. Four
negatives, all from the service file. The starting list of negatives was left out: "we
sell training, so those are our words". Page: the supervisor-training service page.
Tracking tested by the founder on 27 August, with and without consent.

## Change log

- 2026-08-31 — launched by the founder.
- 2026-10-05 — eight negatives added after the weekly check: online, free, certificate,
  certificates, certification, construction, job, jobs.
- 2026-10-11 — ended on the planned date.

## Weekly checks

| Date | Spend to date | Clicks to date | Spend on wrong searches | What was done |
|------|--------------:|---------------:|------------------------:|---------------|
| 2026-09-07 | 128.40 | 22 | 9.80 | Nothing. One search for an online course was seen and not acted on |
| 2026-09-14 | — | — | — | Not done. The founder was on site |
| 2026-09-21 | — | — | — | Not done |
| 2026-09-28 | — | — | — | Not done |
| 2026-10-05 | 771.90 | 133 | 302.10 | Eight negatives added |
| 2026-10-12 | 912.40 | 157 | 316.70 | Final check |

By the stop conditions the campaign should have been paused on 21 September. Nobody did it.

## Results

Google Ads export of 19 October 2026, campaign `supervisor-training-search | run-01`.

### By keyword

| Keyword | Match | Impressions | Clicks | Cost | Avg. CPC | Conversions |
|---------|-------|------------:|-------:|-----:|---------:|------------:|
| shift supervisor training | phrase | 1480 | 41 | 236.98 | 5.78 | 1 |
| shift supervisor training | exact | 310 | 19 | 121.60 | 6.40 | 1 |
| supervisor training programme | phrase | 3260 | 78 | 421.20 | 5.40 | 2 |
| supervisor training for manufacturing | phrase | 205 | 14 | 99.12 | 7.08 | 0 |
| team leader training manufacturing | phrase | 120 | 5 | 33.50 | 6.70 | 0 |

### By ad

| Ad | Impressions | Clicks | Cost | Avg. CPC | Conversions |
|----|------------:|-------:|-----:|---------:|------------:|
| in-house-programme--v1 | 5050 | 138 | 779.78 | 5.65 | 4 |
| manufacturing--v1 | 325 | 19 | 132.62 | 6.98 | 0 |

### By search term

| Search term | Keyword | Impressions | Clicks | Cost | Verdict |
|-------------|---------|------------:|-------:|-----:|---------|
| supervisor training course online | supervisor training programme | 690 | 21 | 111.30 | wrong |
| shift supervisor training | shift supervisor training (exact) | 262 | 17 | 110.50 | relevant |
| shift supervisor training course | shift supervisor training (phrase) | 380 | 12 | 73.20 | unclear |
| free supervisor training certificate | supervisor training programme | 455 | 14 | 70.70 | wrong |
| supervisor certificate course | supervisor training programme | 360 | 11 | 61.60 | wrong |
| supervisor training for manufacturing companies | supervisor training for manufacturing | 96 | 8 | 59.20 | relevant |
| construction supervisor training card | shift supervisor training (phrase) | 245 | 9 | 48.60 | wrong |
| in house supervisor training programme | supervisor training programme | 88 | 6 | 36.60 | relevant |
| shift supervisor jobs | shift supervisor training (phrase) | 210 | 5 | 24.50 | wrong |
| Not shown by Google | — | 2589 | 54 | 316.20 | — |

Visible: 103 of 157 clicks and 596.20 of 912.40 EUR (65%). Wrong searches took 60 clicks
and 316.70 EUR, 53% of the visible spend.

### Enquiries

| ID | Date | Keyword | In Google's count | Qualified | Reason | Opportunity |
|----|------|---------|-------------------|-----------|--------|-------------|
| E1 | 2026-09-03 | supervisor training programme | yes | no | One person who wants a certificate | — |
| E2 | 2026-09-11 | supervisor training programme | yes | no | Student asking for free material | — |
| E3 | 2026-09-22 | shift supervisor training (exact) | yes | yes | 340 employees, two shifts, 14 supervisors, training cancelled twice | coldbrook-components--supervisor-training--2026-09 |
| E4 | 2026-09-29 | shift supervisor training (phrase) | yes | no | Building contractor who needs a one-day course and a site card | — |
| E5 | 2026-10-08 | unknown | no | no | Plant with three supervisors; the programme needs six. Said on the phone that they clicked the ad | — |

Google counted 4 enquiries, we counted 5. E5 phoned instead of using the form.

Cost per enquiry: 182.48 EUR. One qualified enquiry for 912.40 EUR.

## Conclusions

| # | Conclusion | Evidence | Events | Strength | Learning |
|---|------------|----------|-------:|----------|----------|
| 1 | People who type online, free, certificate, construction, or jobs do not buy a programme for a plant | 60 of 103 visible clicks, 316.70 EUR; read from the search terms | — | direct | L01 |
| 2 | "supervisor training programme" attracts individuals, not plants. This was the assumption the plan stood on, and it was wrong | 46 of its 52 visible clicks were wrong searches; E1 and E2 | — | direct | L02 |
| 3 | Three missed weekly checks were the most expensive mistake of the run | Wrong searches cost 9.80 EUR by 7 September and 302.10 EUR by 5 October | — | direct | L03 |
| 4 | Google's number misses people who phone | 4 counted, 5 real | — | direct | L04 |
| 5 | We do not know whether ads pay | 1 qualified enquiry for 912.40 EUR, ceiling 520. The same campaign, repeated, could bring none or five | 1 | weak | — |

## Decision

`change`. By the rules of 24 August, two of them apply: one qualified enquiry is too few to
judge, and 53% wrong searches is over the 30% limit. The keywords come first.

Not `stop`: a third of all the money went to searches that could never bring a client, so
the service has not had a fair test yet.

## Next run

One change: the keywords. Pause "supervisor training programme" and bid on what plants
type instead, "in house" and "on site". Same ads and same page, so that the effect of the
keywords can be seen.

## Later outcomes

- 2026-10-30 — E3: call held on 29 September, brief written, no proposal yet. They decide
  on next year's training budget on 12 November.
