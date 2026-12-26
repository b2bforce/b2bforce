# Settings, Tracking, Consent

Checked against Google's documentation on 2026-12-26. Google changes screens and defaults
several times a year. If the account shows something else, trust the account, then update
this file.

## Settings for a small Search campaign

Google's defaults aim for reach. A test with a small budget needs the opposite.

| Setting | Google's default | Set to | Why |
|---------|------------------|--------|-----|
| Campaign type | — | Search | Intent is visible in the search |
| AI Max | [On in new Search campaigns](https://support.google.com/google-ads/answer/15909989?hl=en) | **Off** | It adds broad and keywordless matching, rewrites ads, and can change the page people land on |
| Search partners, Display Network | [Included, at High priority](https://support.google.com/google-ads/answer/18385152?hl=en) | **Opted out** in the campaign's network settings | Spend stays on Google Search. "Low priority, 0%" is not enough: priorities do not apply to Search campaigns with a total budget |
| Location option | ["Presence or interest"](https://support.google.com/google-ads/answer/1722038?hl=en) | **Presence** | Otherwise people elsewhere who showed interest in the place see the ad |
| Match type | [Broad](https://support.google.com/google-ads/answer/7478529?hl=en) | Exact and phrase, typed with `[ ]` and `" "` | See `keyword-intent.md` |
| Bidding | Conversions, if the goal is leads | **Maximize clicks with a maximum CPC limit**, or Manual CPC | There is no conversion history to learn from yet. Maximize clicks looks for cheap clicks, not good ones, so the negatives and the weekly check matter; Manual CPC lets you pay more for the best keywords |
| Budget | Average daily | **Campaign total budget** with start and end date | See below |
| Automatically applied recommendations | Off unless someone turned it on | **Off**, and check the History tab | They can add broad keywords, search partners, and new bid strategies ([list](https://support.google.com/google-ads/answer/10279006?hl=en)) |
| Language | The campaign setting [is being removed](https://support.google.com/google-ads/answer/1722078?hl=en) from Search since September 2026 | Ads, keywords, and page in one language | Google matches on the ad's language |
| EU political ads | A declaration is [required for campaigns that target the EU](https://developers.google.com/google-ads/api/docs/api-policy/eu-par) | "No", for a normal service campaign | — |

Set the maximum CPC limit no higher than the "highest CPC that still works" from the
go/no-go. Google may still charge slightly more when bid adjustments apply, so leave
those empty.

### Budget: use a cap Google enforces

| Type | What Google may charge |
|------|------------------------|
| [Campaign total budget](https://support.google.com/google-ads/answer/10486938?hl=en) | Never more than the total. No daily limit: one day can be expensive. 3–90 days, new campaigns only, and the type cannot be changed later |
| [Average daily budget](https://support.google.com/google-ads/answer/1704443?hl=en) | Up to 2× the daily amount on one day, and up to 30.4× in a month. It runs until someone stops it |

A run is one budget and one period, so the total budget fits it exactly. For the next run,
copy the Google campaign, set the new dates and total, and add the run number to its name:
`it-support-search | run-02`. Results of the two runs then never mix. The cost is that the
copied keywords start without a history, which matters little at 150 clicks.

With an average daily budget, set `budget_cap` to at least 30.4 × the daily amount × the
number of calendar months the run touches, give the campaign an end date, and record
`daily_budget` in the run file.

## Tracking

Counting has to survive two facts: people refuse cookies, and some of them phone.

**Required before launch**

1. **A conversion action for the enquiry**, on the page or event that only a sent form
   reaches. Set it to **primary** and set *Count* to
   [One](https://support.google.com/google-ads/answer/3438531?hl=en): "Every" is the default
   for website conversions and counts one person twice. Newsletter sign-ups, scrolls, and
   button clicks are secondary or not tracked.
2. **A source that travels with the enquiry.** Keep auto-tagging on, add
   `utm_source=google&utm_medium=cpc&utm_campaign={campaign}--run-{NN}&utm_term={keyword}`
   to the final URL suffix, and store those values in hidden fields of the form. Google
   replaces `{keyword}` with the keyword; you replace `{campaign}` and `{NN}`.
3. **A question on the first call**: "How did you find us?" It costs nothing and catches
   the people the tags miss.
4. **A conversion window** longer than your buyers take to write. The default is
   [30 days](https://support.google.com/google-ads/answer/3123169?hl=en), the maximum 90.

**The test.** A human opens the final URL with the test parameters, accepts the banner,
sends the form, and checks three places: the enquiry arrived, it carries the source, and
[Tag Assistant](https://support.google.com/google-ads/answer/10989978?hl=en) shows the
conversion. Repeat once with consent refused: the enquiry must still arrive. Delete the
test enquiries. The conversion need not appear in Google Ads reports: without a real ad
click it may never do so. Write the date and the person into the run file. Test at most 30
days before launch, and again after any change to the form, page, or consent banner.

**The firm's own log decides.** Google's conversion count and the number of real enquiries
differ for normal reasons. Count enquiries from the inbox or CRM, qualify each one, and
report both numbers.

**Optional, later.** Google can receive the news that an enquiry became qualified or won,
through
[enhanced conversions for leads](https://support.google.com/google-ads/answer/15713840?hl=en)
and its Data Manager. Google recommends this over the older click-ID import. It is worth
the work once automated bidding is realistic; at two enquiries a month a person reading
them learns more. It sends hashed contact data to Google, so it needs consent and a line
in the privacy policy.

## Consent: EEA, UK, Switzerland

- Google's EU user consent policy
  [requires consent](https://support.google.com/google-ads/answer/13695607?hl=en) before
  its tags are used for measurement or personalised ads with people in the EEA, and the
  choice has to be passed on through consent mode. Google
  [names the UK and Switzerland too](https://support.google.com/google-ads/answer/16147066?hl=en).
- [Consent mode](https://support.google.com/google-ads/answer/10000067?hl=en) is not a
  banner. It carries the answer from your banner to Google's tags.
- Some visitors refuse, so Google's conversion count will be too low. That is one more
  reason to count your own enquiries.
- The hidden source fields are personal data once they are attached to a name. Mention
  them in the privacy policy and keep them in the CRM.

This describes Google's rules. It is not legal advice, and national law may ask for more.

## Stop conditions

They stop the **spending**, at once and without a discussion. Whether the campaign ends is a
separate decision, made when the run is closed. Write them in `campaign.md` before launch.
Defaults:

1. The cap is reached.
2. The page, the form, or the tracking is broken: pause the same day.
3. Nobody can answer enquiries for more than two working days: pause.
4. Two weekly checks in a row did not happen: pause until someone has time.
5. Half the cap is spent, there is no enquiry of any kind, and more than half of the
   visible spend went to searches that fit no buyer: pause and rework the keywords.

## Later options

None of these is wrong. Each needs something a first run does not have.

| Option | Reasonable when | Watch |
|--------|-----------------|-------|
| Smart Bidding (Maximize conversions, Target CPA) | Qualified enquiries, not form submissions, are sent back to Google, and there are about 30 conversions in the period you judge. Google allows it from day one, and [recommends judging it over at least 30 conversions](https://support.google.com/google-ads/answer/7065882?hl=en) | Many B2B firms never reach that number. Staying with a CPC limit is a fine permanent answer |
| Broad match | Smart Bidding works and the negative list is mature | Google calls Smart Bidding critical for broad match |
| AI Max | The same, plus excluded URLs and a human who reads the generated lines | With final URL expansion on, pinned lines are not respected. Google says its parts need conversion-based bidding |
| A second service, or more countries for a campaign that runs | The first campaign has a known cost per qualified enquiry | A second service needs its own go/no-go and folder. Countries chosen before the first run are part of that run's plan |
| Performance Max | Search already works, qualified enquiries go back to Google, and there is money to lose | One campaign spends across Search, YouTube, Display, Gmail, and Maps. Exclude your own brand |
| Display or remarketing | Enough visitors to form an audience, and consent for personalised ads | Separate campaign and budget |

## Things that look like goals and are not

- **Optimization score** and recommendations: many suggest more spend or more automation.
  Read them, apply by hand what fits the run's plan.
- **Ad Strength**: a check of variety, not of results.
- **Quality Score**: Google's
  [own words](https://support.google.com/google-ads/answer/6167118?hl=en) are that it is a
  diagnostic, not an input in the auction, and should not be optimised. Low "landing page
  experience" is a reason to look at the page.
- **"Learning" status**: a label that
  [lasts at most 7 days](https://support.google.com/google-ads/answer/13020501?hl=en). It is
  not a reason to wait or to panic.
