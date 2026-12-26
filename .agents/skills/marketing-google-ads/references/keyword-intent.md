# Keywords: Which Searches to Buy

A keyword is worth money when the person typing it could sign a contract for this
service. In B2B the same words are typed by students, job seekers, and people who want to
do it themselves, and a small budget cannot carry them.

## Intent, from best to worst

Examples use fictional services. Replace the service words, keep the pattern.

| Intent | Pattern | Examples | Ads? |
|--------|---------|----------|------|
| **Hire** | service + company / firm / agency / provider / consultant | "payroll outsourcing company", "warehouse safety consultant" | Start here |
| **Hire for a situation** | service + industry, size, system, or place | "it support for law firms", "erp integration for distributors" | Start here |
| **Price** | service + cost / price / quote | "iso 9001 audit cost" | Yes, if the page says something about price |
| **Compare** | "best … company", "… alternatives", "outsource vs in-house …" | "best payroll provider for manufacturers" | Yes, if the page helps to compare |
| **Problem with a deadline** | the thing that went wrong, or a date | "failed iso audit what next" | Test, in its own ad group |
| **Learn** | what is / how to / template / example / checklist | "how to run a safety audit" | No. Write about it: `marketing-content-ideas` |
| **Become one** | course / certificate / jobs / salary | "safety auditor certification" | No. Negative keyword |
| **Find you** | the firm's own name | — | Not in this campaign; see below |

Two tests for each candidate:

1. **Say it aloud as the persona.** Would an operations director type this when they need
   a supplier this quarter?
2. **Search for it** in the target country. If the results are courses, job boards, and
   definitions, Google has already decided what people mean by it.

## Words with two meanings

These cause most of the waste in service firms:

| Word | Buyer means | Everyone else means |
|------|-------------|---------------------|
| training, course | a programme for our staff | a class for me |
| consulting, audit, accounting | a firm to hire | a job or a degree |
| support, help desk | outsource it | a phone number for a product |
| management | someone to run it | software |
| services | a supplier | public services |

If a keyword contains one of them, add the words that only a buyer uses: "in-house",
"for our team", "company", "provider", an industry, a plant or office size.

## Where to find candidates

In this order, because the first ones are how buyers talk:

1. The buyer's words in `sales/opportunities/*/!_discovery.md`.
2. The service file's problem and fit criteria; the ICP's pain points and trigger events.
3. Existing research in `marketing/seo/`.
4. Keyword Planner, for search numbers and variants. It needs a Google Ads account with
   billing details. Set the countries first.
5. Later: the campaign's own search terms report, which beats all of the above.

`tool-dataforseo` (`keyword.sh`) returns volume and CPC too, but its script always asks for
English. For another language use Keyword Planner.

Take 5–15 keywords. More than that spreads 150 clicks so thinly that no keyword can be
judged. One ad group holds keywords that the same ad and the same page can answer; if the
ad needs a different promise, it is a different ad group.

## Match types

Google's definitions are looser than the names
([matching options](https://support.google.com/google-ads/answer/7478529?hl=en),
[close variants](https://support.google.com/google-ads/answer/9342105?hl=en)):

| Match | Notation | Shows for | Use |
|-------|----------|-----------|-----|
| Exact | `[payroll outsourcing company]` | Searches with the same meaning or intent, not only these words | The best hiring keywords |
| Phrase | `"payroll outsourcing company"` | Searches that include the meaning, with more words around it | Most of the first run |
| Broad | `payroll outsourcing company` | Anything Google considers related | Not at the start. Google itself says broad match needs Smart Bidding |

Close variants cannot be switched off. An exact keyword will match synonyms you did not
choose, so the search terms report matters even for exact match.

Skip a second, nearly identical keyword: "payroll outsourcing firm" and "payroll
outsourcing company" mostly reach the same searches.

## Negative keywords

Negatives work by different rules
([Google](https://support.google.com/google-ads/answer/2453972?hl=en)):

| Match | Blocks a search when |
|-------|----------------------|
| Negative broad | it contains **all** the words, in any order |
| Negative phrase | it contains the words in this order |
| Negative exact | it is exactly these words |

**Negatives do not cover close variants.** `job` does not block "jobs", and `course` does
not block "courses": add singular and plural, and synonyms. Misspellings and capital
letters are covered.

Start with single words that no buyer of this service uses. One word as negative broad
blocks every search that contains it.

### Starting list for service firms

Go through it with the user. Delete every word a real buyer could use.

| Group | Words | Keep out of the list when |
|-------|-------|---------------------------|
| Job seekers | job, jobs, salary, salaries, vacancy, vacancies, career, careers, internship, internships, cv, resume | The firm sells recruitment; "salary" is also a word of payroll buyers |
| Learners | course, courses, certificate, certificates, certification, degree, diploma, tutorial, tutorials, exam, book, books, pdf, ppt | The firm sells training: check each word, some buyers do say "course". "book" also stops "book keeping" |
| Do it yourself | template, templates, example, examples, diy, checklist, software, app, excel | The page offers one, or the service is about software |
| No budget | free | There is a free first step and the ad mentions it |
| Definitions | meaning, definition, wikipedia, "what is" | — |
| Existing customers of others | login, "customer service", "phone number", portal | — |
| Private people | personal, home, student, students | The word also describes a client: "home care provider", "home builders" |
| Out of scope | whatever the service file lists under `## Out of scope` | — |

"Cheap", "best", and "small business" are not automatic negatives. They describe a buyer;
whether it is your buyer depends on the ICP.

Before adding a negative, compare it with every active keyword. A negative that covers a
keyword silently stops it. `scripts/validate-google-ads.sh` checks this for every row.

Use phrase or exact negatives for combinations. For a firm that sells in-house training,
`"online course"` is safer than `course`.

## Your own name, and competitors' names

**Own name.** Search for it. If the firm's site is first and no competitor's ad is above
it, there is nothing to buy. If someone advertises on it, consider a small separate
campaign, and never add its results to this one: people who already know the firm say
nothing about whether ads find new clients.

**Competitors' names.** Leave them out of the first run. People typing one have
usually chosen a company already, and your page would need an honest comparison. Never put
another firm's name in ad text; Google also restricts trademarks there
([policy](https://support.google.com/adspolicy/answer/6118?hl=en)).
