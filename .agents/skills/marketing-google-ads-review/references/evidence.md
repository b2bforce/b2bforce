# Metrics and Evidence

## Metrics

| Metric | Formula | What it answers |
|--------|---------|-----------------|
| Click rate (CTR) | clicks ÷ impressions | Does the ad fit the search? |
| Average CPC | cost ÷ clicks | What does a visitor cost? |
| Enquiry rate | enquiries ÷ clicks | Does the page do its job? |
| Qualified rate | qualified enquiries ÷ enquiries | Do the right people write? |
| Cost per enquiry | cost ÷ enquiries | A step on the way. Cheap and wrong is still wrong |
| **Cost per qualified enquiry** | cost ÷ qualified enquiries | Compare with `max_cost_per_qualified_enquiry` |
| Visible spend | cost of the terms in the search terms report ÷ total cost | How much of the picture can we see? |
| Wrong-search share | cost of terms marked `wrong` ÷ cost of visible terms | How much of the visible money missed? |
| Cost per won client | cost ÷ won engagements from this campaign | The real answer, months later |
| Return | (gross profit of won engagements − cost) ÷ cost | Did it pay? |

With zero in the denominator the metric does not exist. Write "912.40 EUR, 0 qualified",
not a cost per qualified enquiry.

"Enquiries" and "qualified enquiries" come from the firm's records. "Conversions" is
Google's count. Name which one you use.

Quote the wrong-search share together with the visible spend: "53% of the spend we can
see, which is 65% of all spend".

## How strong is the evidence?

Count the **events** behind a conclusion. For cost per qualified enquiry the events are
qualified enquiries. For the enquiry rate they are enquiries. For a click rate, clicks.

| Strength | Rule |
|----------|------|
| `direct` | Nothing is estimated. A search term says "jobs", a setting was wrong, a check was missed. One case is enough |
| `weak` | Fewer than 10 events. Also zero events, when fewer than 3 were expected |
| `moderate` | 10–29 events; or zero events when 3 or more were expected |
| `strong` | 30 or more events |

Add up events over several runs if page, offer, and countries stayed the same. Four runs with
one qualified enquiry each are 4 events, still `weak`.

The limits 3, 10, and 30 are this repo's choice. They follow from how far a small count can
be from the truth:

| Counted | The true level is probably between (95%) |
|--------:|------------------------------------------|
| 0 | 0 and 3.7 |
| 1 | 0.03 and 5.6 |
| 2 | 0.2 and 7.2 |
| 3 | 0.6 and 8.8 |
| 5 | 1.6 and 11.7 |
| 10 | 4.8 and 18.4 |
| 20 | 12.2 and 30.9 |
| 30 | 20.2 and 42.8 |

Example: 900 EUR and 2 qualified enquiries is 450 EUR each. The same campaign, repeated,
could as well bring 7 (129 EUR each) or none. The 450 is arithmetic, not a price.

**Zero from a keyword.** No enquiry in 30 clicks still allows a true enquiry rate of up to
about 10%; in 100 clicks, up to about 3%; in 300 clicks, up to about 1%. If your page turns
4% of visitors into enquiries, a keyword with 30 clicks and none has shown nothing.

**Comparing two things** (keywords, ads, months) needs more data than judging one. Below 30
events on each side, do not name a winner. Look at what people typed instead: that is
`direct` evidence and it arrives with the first click.

**More looking means more accidents.** Among ten keywords one will look good by chance.
Write down what you expected before you look.

## Reading the numbers

Work from the top. An early problem explains the later symptoms.

| What you see | Look at | Likely next change |
|--------------|---------|--------------------|
| Hardly any impressions | Keyword status, approval of the ad, countries, CPC limit | A fault: fix it. Otherwise too few searches: go/no-go again |
| Impressions, few clicks | Search terms first, then the ad | Wrong searches → keywords. Right searches → ad |
| Clicks from wrong searches | Verdicts in the search terms table | Negatives now; keywords in the next run |
| Right clicks, no enquiries | The page on a phone, the form, the first screen against the ad | Landing page |
| Enquiries, few qualified | Reasons in the enquiries table | Say who it is for, in the ad and on the page |
| Qualified, nothing won | `outcome.md` reasons, time to first reply | Not an ads problem |
| Google counts fewer than you | Refused consent, phone calls, another device | Nothing, if you can explain it |
| Google counts more than you | Test submissions, count set to "Every", a wrong event as primary | Repair the tracking; the run's conversion numbers are not usable |
| Spend far below the cap | CPC limit too low, or too few searches | Compare with Keyword Planner's bid range |
| A sudden change | Change history, automatically applied recommendations, the page, the season | Find the cause before changing anything |

## Leave alone

- Daily ups and downs. One week at this volume is noise.
- Keywords with few clicks and relevant search terms.
- Average position, Quality Score, Ad Strength, optimization score.
- The bid, because one competitor appeared above you.
- A run that is "nearly" conclusive. End it on the planned date and decide with what it
  shows.

## Wording

| Do not write | Write |
|--------------|-------|
| Google Ads works for us | 3 qualified enquiries for 940 EUR in six weeks; ceiling 520 EUR. Weak evidence, promising |
| This keyword does not convert | 28 clicks, no enquiry. Too few to say |
| The new ad improved the click rate | Click rate 4.1% after 3.2%, and the keywords changed too. Cause unknown |
| We wasted 40% of the budget | 317 EUR of 596 EUR visible spend went to searches for courses and jobs |
