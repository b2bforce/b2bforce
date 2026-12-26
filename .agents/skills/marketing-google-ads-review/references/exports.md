# Exports from Google Ads

Four CSV files from the Google Ads website are enough. API access is optional; if an agent
has it, read only, and set `results_source: google_ads_api`.

## Before exporting

- Set the date range to **the run's dates**, first to last day, in every report.
- Include paused campaigns, ad groups, keywords, and ads. A filter on "enabled" drops their
  cost from the table.
- Use the same day for all four files, and write it into `results_exported`.
- Save them in `tmp/google-ads/{campaign}/run-{NN}/`. `tmp/` is gitignored: raw search
  terms can contain names, and the run file keeps the rows that matter.

## The four files

| # | Report | Where | Columns |
|---|--------|-------|---------|
| 1 | Campaign | Campaigns | Campaign, Impressions, Clicks, Cost, Conversions |
| 2 | Keywords | Campaigns → Audiences, keywords and content → Search keywords | Search keyword, Match type, Ad group, Impressions, Clicks, Cost, Avg. CPC, Conversions |
| 3 | Search terms | Campaigns → Insights and reports → Search terms | Search term, Match type, **Keyword**, Ad group, Impressions, Clicks, Cost, Conversions |
| 4 | Ads | Campaigns → Ads | Ad (headline), Ad group, Impressions, Clicks, Cost, Conversions |

In the search terms report the Keyword column is hidden: add it under Columns →
Attributes. "Match type" there says how the search matched, not how the keyword is set.

Then the download icon → CSV. Menu names move; if one is missing, use the search box in
Google Ads.

Useful when a question needs them, not every time: impression share columns
([what they mean](https://support.google.com/google-ads/answer/2497703?hl=en)), change
history (who changed what), and the locations report.

## Reading the files

1. The first lines can be a report title and a date range. Find the header row, and check
   that the date range is the run's.
2. Remove total rows before adding up. Take the campaign totals from file 1.
3. Numbers can use a decimal comma or a thousands separator, depending on the account
   language. Check one row by hand: clicks × average CPC ≈ cost.
4. Keywords and ads must each add up to file 1. Write a difference as `Not attributed`.
5. Search terms add up to less. `Not shown by Google` = campaign totals − visible terms.
   Google leaves out terms that too few people searched for, and nothing brings them
   back.
6. Conversions can have decimals when Google splits the credit between clicks. Keep them;
   the firm's enquiry count is a whole number.
7. Google books a conversion on the day of the click, not on the day the form was sent
   ([explained here](https://support.google.com/sa360/answer/9250611?hl=en)). The same period
   exported a month later can show more.

## Search terms with personal data

People type names, emails, and phone numbers into Google. Before a term goes into the run
file, replace that part with `[name removed]`.
