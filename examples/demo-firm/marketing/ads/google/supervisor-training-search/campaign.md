---
fixture: true
campaign: supervisor-training-search
status: active
decision: go
decided: 2026-08-24
service: supervisor-training
icp: mid-market-manufacturing
persona: operations-director-mid-market-manufacturing
final_url: https://example.com/ferrymark/supervisor-training
page_checked_at: 2026-08-25
locations: [Ireland, Netherlands]
language: en
currency: EUR
engagement_value: 26000
gross_margin: 40
close_rate: 12.5
acquisition_share: 40
max_cost_per_qualified_enquiry: 520
expected_cpc: 6.5
enquiry_rate: 4
qualified_rate: 50
owner: founder
updated: 2026-10-23
---

# Campaign — supervisor training, Google Search

One service, one campaign. Ireland and the Netherlands, because Marta can walk a floor in
both and deliver in English.

## Go / no-go

Decided on 24 August 2026 by the founder.

| Input | Value | Source |
|-------|------:|--------|
| Engagement value | 26,000 EUR | The smaller option in the Northwind proposal of 20 May. The 34,000 EUR we won there came from an existing client, so we do not plan with it |
| Gross margin | 40% | Founder |
| Close rate | 12.5% (1 in 8) | `assumption`. Our one recorded win was repeat work and says nothing about strangers |
| Acquisition share | 40% of gross profit | Founder's decision |
| CPC | 6.50 EUR | Keyword Planner, 24 August: top-of-page bid, high range, weighted by searches, rounded |
| Visitors who enquire | 4% | `assumption` |
| Enquiries that fit | 50% | `assumption` |
| Searches | 3,400 a month | Keyword Planner, 24 August, five keywords, both countries |

| Line | Calculation | Expected | Worse case (2.5% enquire, 40% fit) |
|------|-------------|---------:|-----------------------------------:|
| Gross profit | 26,000 × 40% | 10,400 | 10,400 |
| Break-even per qualified enquiry | 10,400 × 12.5% | 1,300 | 1,300 |
| Ceiling | 1,300 × 40% | 520 | 520 |
| Clicks per qualified enquiry | 1 ÷ (enquire × fit) | 50 | 100 |
| Cost per qualified enquiry | 6.50 × clicks | 325 | 650 |
| Budget for three | × 3 | 975 | 1,950 |

**1. Can the service pay?** In the expected case, yes. In the worse case, no. The answer
depends on two rates nobody here has ever measured, which is the reason to test.

Without knowing our enquiry rate we turned it around: at 520 EUR and 50% fitting
enquiries, 2.5 of 100 visitors have to write. The founder believes in 4.

**2. Enough searches?** 3,400 × 40% shown × 8% clicks (both `assumption`) = about 109 clicks
a month. The test needs 150, so six weeks.

**3. Can we lose it?** The founder: "Yes, 980 EUR once. Not every quarter."

Decision: `go`, for one test of at most 980 EUR.

## Settings

| Setting | Value |
|---------|-------|
| Type | Search, Google Search only; search partners and Display off |
| AI Max | Off. It was preselected when the campaign was created |
| Locations | Ireland, Netherlands; option "Presence" |
| Match types | Exact and phrase |
| Bidding | Maximize clicks, maximum CPC limit 8.00 EUR (highest that still works: 520 × 4% × 50% = 10.40) |
| Budget | Campaign total budget with an end date, one Google campaign per run |
| Automatically applied recommendations | Off |
| EU political ads | No |

## Tracking

- Conversion: "Programme enquiry", on the thank-you page. Primary, count One, window
  60 days.
- The form stores the campaign and the keyword in hidden fields since 26 August. They stay
  in the CRM.
- The founder asks every new contact: "How did you find us?"
- Consent banner with consent mode. Someone who refuses is missing from Google's number.

This records where **ad** enquiries come from. It does not answer the open data request in
`pdca/content-to-pipeline/`: enquiries from the blog or a referral still arrive without a
source.

## Stop conditions

1. The cap is reached. Google enforces it.
2. Page, form, or tracking broken: founder pauses the same day.
3. Nobody can answer enquiries for more than two working days: founder pauses.
4. Two weekly checks missed in a row: founder pauses. *Not followed in run 01.*
5. Half the cap spent, no enquiry, and more than half of the visible spend on wrong
   searches: pause and rework the keywords.
