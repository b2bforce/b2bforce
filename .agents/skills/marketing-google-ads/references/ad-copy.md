# Ad Copy

A B2B search ad has two jobs: tell the right buyer they found the service they typed, and
tell everyone else not to click. Every wrong click is paid for, so a clear "not for you"
earns its place.

## Limits

One **responsive search ad**: you supply the lines, Google combines them.

| Field | Number | Characters | Source |
|-------|--------|-----------:|--------|
| Headline | 3–15 | 30 | [Google](https://support.google.com/google-ads/answer/7684791?hl=en) |
| Description | 2–4 | 90 | same |
| Path | 0–2 | 15 | same |
| Sitelink text | — | 25 | [Google](https://support.google.com/google-ads/answer/2375416?hl=en) |
| Sitelink description | 2 per sitelink, or none | 35 | [Google](https://developers.google.com/google-ads/api/reference/rpc/v26/SitelinkAsset) |
| Callout | — | 25 | [Google](https://support.google.com/google-ads/answer/6079510?hl=en) |
| Structured snippet value | 3 or more per header | 25 | [Google](https://developers.google.com/google-ads/api/reference/rpc/v26/StructuredSnippetAsset) |

Spaces count. Characters in double-width scripts (Chinese, Japanese, Korean) count as
two; the validator counts them as one, so check those by hand.

Headline 1, headline 2, and description 1 are the only positions where a pinned line
always shows. Google does not guarantee the other positions, so nothing essential may
depend on them.

## How many

- **One ad per ad group in the first runs.** Google recommends at least two. With 150
  clicks a second ad halves what you can learn from each, so this skill departs from the
  recommendation on purpose.
- **8–10 headlines and 3–4 descriptions** that say different things. Five versions of one
  sentence are one headline.
- **Pin two or three service lines to headline 1.** They answer the search. Leave the rest
  free. Pinning lowers Ad Strength; that is acceptable, because Ad Strength
  [is not used in the auction](https://support.google.com/google-ads/answer/9921843?hl=en).

## Line patterns

Fictional firms. Counts include spaces.

| Job of the line | Pattern | Example | Chars |
|-----------------|---------|---------|------:|
| Name the service | what they typed | Payroll Outsourcing Company | 27 |
| Name the buyer | for + industry, size, or role | For Firms With 50–300 Staff | 27 |
| Name the situation | the moment they search | Payroll Lead Leaving? | 21 |
| Say how it works | one concrete fact about delivery | One Named Payroll Specialist | 28 |
| Prove it | a verified number from a proof record | 24 of 24 Supervisors Finished | 29 |
| Qualify by price | a real starting price | Audits From 4,800 EUR | 21 |
| Next step | what happens after the click | Book a 20-Minute Call | 21 |
| Turn people away | who it is not for | Company Contracts Only | 22 |

Descriptions carry the detail:

| Example | Chars |
|---------|------:|
| We run payroll for companies with 50–300 staff. One named specialist, fixed monthly fee. | 88 |
| Not a course and not software: our auditors visit your site and write the action plan. | 86 |

### Weak and better

| Weak | Why | Better |
|------|-----|--------|
| Leading HR Solutions | Nobody searches for it; a claim without proof | HR Outsourcing for Factories |
| Unlock Your Team's Potential | Could be any firm | Supervisor Training On Shift |
| Best IT Support 2026 | "Best" needs a source | IT Support for Law Firms |
| Contact Us Today! | Says nothing about what happens next | Reply Within 1 Working Day |
| Save 30% on Payroll | An invented result | Fixed Monthly Payroll Fee |

"Reply Within 1 Working Day" is a promise. Write it only if the service file says so and
someone keeps it.

## Claims

Every line in `ads.md` has a claim source:

| Source | Use |
|--------|-----|
| `none` | The line makes no factual claim: a service name, a call to action |
| `service` | A fact in the service file: process, duration, price, fit criteria |
| `proof: {slug}` | A client result. Public material, so the record needs `usable_publicly: true`, and naming the client needs `client_public: true` (Proof Gate in `AGENTS.md`) |

Any line with a digit needs `service` or `proof`, and the number has to stand in that file.
"Best", "leading", and "cheapest" always need a proof record. No record, no claim: write
`proof_needed: {what is missing}` below the version's heading and use a line without it.

Google's own rules also apply: no
[false or unrealistic claims](https://support.google.com/adspolicy/answer/6086777?hl=en),
no phone number in ad text, no gimmicky punctuation, capitals, or repetition
([editorial policy](https://support.google.com/adspolicy/answer/6021546?hl=en)).

## Match the page

The page has to repeat the ad's promise in its first screen, in the same words. If the ad
says "For Firms With 50–300 Staff" and the page says "for businesses of all sizes", fix
one of them before launch. A price in the ad must be on the page.

Language: write ads in the language of the keywords and of the page. Google matches
Search ads to people by the language of the ad
([Google](https://support.google.com/google-ads/answer/1722078?hl=en)).

## Assets

Add sitelinks and callouts; they cost nothing extra to show. Four sitelinks a service firm
usually has: the process, a public case study, the price or scope page, and about the
team. Leave out a sitelink whose page does not exist. In Google's structured snippets the
header "Service catalog" fits most firms.

## Versions

Published text is never edited in `ads.md`. A change means a new section, `--v2`, with
what changed and which learning led to it. Changing the text in Google Ads without a new
version makes the results of both unreadable.
