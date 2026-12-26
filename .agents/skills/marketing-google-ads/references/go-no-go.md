# Go / No-Go

Three questions, in this order. A "no" to any of them ends the plan.

1. Can this service pay for its clicks?
2. Do enough people search for it?
3. Can the firm afford to lose the whole budget it approves?

## Inputs

Ask for each one. Next to it, write where it came from: a record, Keyword Planner with a
date, or `assumption`.

| Input | Meaning | Where it usually comes from |
|-------|---------|-----------------------------|
| `engagement_value` | Value of a typical first engagement with a new client | Past `outcome.md` files, invoices |
| `gross_margin` | Share left after the cost of delivering the work, in % | The owner |
| `close_rate` | Qualified enquiries that become clients, in % | Past outcomes from **new** clients; not referrals or repeat work, which close more often |
| `acquisition_share` | Share of the gross profit the owner will spend to win a client, in % | The owner's decision |
| `expected_cpc` | Expected cost per click | Keyword Planner "top of page bid (high range)" for these countries, averaged as below |
| `enquiry_rate` | Visitors who send an enquiry, in % | The page's own analytics; otherwise an assumption |
| `qualified_rate` | Enquiries that fit the service, in % | Past enquiries; otherwise an assumption |
| Searches | Monthly searches for the chosen keywords and countries | Keyword Planner |

Keyword Planner's search numbers are rounded averages for the exact keyword, and its bid
ranges are what other advertisers bid in the last 30 days
([Google](https://support.google.com/google-ads/answer/3022575?hl=en)). They are good
enough for a decision about a test and too rough for a forecast.

**Average the bids by searches**, over the shortlisted hiring keywords only:

```text
expected CPC = sum of (searches × high-range bid) ÷ sum of searches
```

A cheap general keyword with many searches would pull the average down and promise
clicks you do not want. Leave it out here if you would leave it out of the campaign.

**When nobody knows a rate**, do not offer an "industry average", and do not copy the 4% and
50% of the example below. Turn the question around and calculate what the page has to
achieve:

```text
enquiry rate needed = expected CPC ÷ (ceiling × qualified rate)
```

In the example below that is 7.00 ÷ (486 × 50%) = 2.9%. Then ask: *"About 3 of 100 visitors
have to write to you. Do you believe that?"* Write the owner's answer down as `assumption`.
Calculate a second, worse case too: about 60% of the enquiry rate and 80% of the qualified
rate.

The **expected case decides**. If only the expected case passes, the decision may still be
`go`, and the text says that the run tests exactly those assumptions.

## 1. Can the service pay for its clicks?

```text
gross profit                    = engagement_value × gross_margin
break-even per qualified enquiry = gross profit × close_rate
ceiling per qualified enquiry    = break-even × acquisition_share

clicks per qualified enquiry     = 1 ÷ (enquiry rate × qualified rate)
expected cost                    = CPC × clicks per qualified enquiry
highest CPC that still works     = ceiling × enquiry rate × qualified rate
```

Pass: expected cost ≤ ceiling. At break-even the firm works for nothing, which is why the
ceiling sits below it.

For a retainer, use the gross profit of the first 12 months at most. Ask how long clients
usually stay, write the answer next to the input, and use that period if it is shorter. For
a small first project that normally leads to more work, use the first project alone. If the
campaign only works with the follow-up work included, the owner has to decide that
knowingly.

## 2. Do enough people search for it?

A test has to be able to give an answer. If the budget is expected to bring three
qualified enquiries and brings none, that happens by chance about 5% of the time, so
"none" means something. If it was expected to bring one, none happens 37% of the time and
proves nothing. So:

```text
test budget       = 3 × expected cost
clicks needed     = test budget ÷ CPC
clicks per month  = searches per month × share of searches where the ad shows × click rate
months needed     = clicks needed ÷ clicks per month
```

The share and the click rate are assumptions before the first run. Afterwards use the
campaign's own figures.

Pass: the clicks arrive within 90 days, which is also the longest period for a Google
Search campaign with a total budget
([Google](https://support.google.com/google-ads/answer/10486938?hl=en)). A longer test
mixes too many changes in the market and in the firm.

**A smaller budget.** If the owner approves less than the test budget, the run can still show
which searches the ads attract. It cannot show whether ads pay. As a rule of this repo, that
is worth doing from about 50 clicks upwards; below that, choose `not_yet`. Use the clicks the
approved budget buys for the 90-day check. Say all this before approval, and write it in
the decision rules.

Set the maximum CPC limit before you trust the volume. A keyword whose bids lie above the
limit will hardly show, so its searches do not count.

## 3. Can the firm afford to lose it?

Ask in these words: *"If this whole budget brings no client, is that acceptable?"*
Nobody can promise a result, and one won engagement may arrive months after the last
click. If the answer is no, the decision is `no_go`.

## Worked example

A fictional consultancy sells a warehouse safety audit with follow-up. The numbers are
invented; copy the method.

| Line | Calculation | Result |
|------|-------------|-------:|
| Engagement value | given | 18,000 EUR |
| Gross profit | 18,000 × 45% | 8,100 EUR |
| Break-even per qualified enquiry | 8,100 × 20% (1 in 5 closes) | 1,620 EUR |
| Ceiling | 1,620 × 30% | 486 EUR |
| Clicks per qualified enquiry | 1 ÷ (4% × 50%), both assumptions | 50 |
| Expected cost | 7.00 EUR × 50 | 350 EUR |
| Highest CPC that still works | 486 × 4% × 50% | 9.72 EUR |
| Test budget | 3 × 350 | 1,050 EUR |
| Clicks needed | 1,050 ÷ 7.00 | 150 |

Question 1 passes: 350 is under 486. In the worse case (2.5% enquire, 40% are qualified)
it takes 100 clicks and 700 EUR, which is over the ceiling. The owner should know that the
plan works only if the page does its job.

Question 2 fails. The keywords have 900 searches a month in the home country. If the ad
shows in 35% of them and 6% of people click, that is 900 × 35% × 6% = 18.9 clicks a month,
and 150 clicks take almost 8 months. **Decision: `not_yet`.** Two more countries where the
firm already works bring the total to 4,000 searches, 84 clicks a month, and a test of
under two months. That is a different plan, and it passes if the firm can really deliver
there. The new decision goes into the same `campaign.md`, dated, above the `not_yet`.

## Reasons not to advertise

| Situation | Decision | Do instead |
|-----------|----------|------------|
| Expected cost above the ceiling | `no_go` | Referrals, content, direct outreach; look again if the price or the page changes |
| Too few searches in the countries served | `not_yet` | Content or outreach: buyers who do not search can still be reached |
| Nobody searches for this service because buyers do not know it exists | `no_go` for Search | Explain the problem first: `marketing-content-ideas` |
| No page about this one service | `not_yet` | `marketing-service-page` |
| Enquiries cannot be counted, or nobody asks where they came from | `not_yet` | Tracking in `setup.md` |
| Enquiries wait for days | `not_yet` | Decide who answers and by when |
| No capacity for a new client in the next months | `not_yet` | Start when there is room |
| The budget is money the firm cannot lose | `no_go` | The cheapest channel is usually an existing client |
| Fewer than 10 possible buyers in the market | `no_go` | Write to them: `sales-prospecting-sequence` |
