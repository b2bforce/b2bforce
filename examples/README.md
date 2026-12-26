# Examples

**Everything in this directory is fiction.** Ferrymark Training and Bramblegate Group
do not exist, their clients are not clients, and every number, quote, and name in
these files was invented for the example. Each file carries `fixture: true` in its
frontmatter, and a file with that flag is never evidence — not in a proposal, not in
a case study, not as firm context. Copy the structure; never copy the facts. The rule
is in [AGENTS.md](../AGENTS.md), section "Firm Context Gate".

Two demos:

- **`demo-firm/`** — a single-brand training firm, the default layout. Start here.
- **`demo-group/`** — a **multi-brand** group: two brands under one firm, `{brand}/`
  path segments on the market side, one shared client bought from both brands,
  a proof record cited across brands, and a people registry for the shared team.
  Read it only if your firm sells under more than one name — the Brand Scope Gate
  in [AGENTS.md](../AGENTS.md) is the rulebook it demonstrates.

Two jobs, one directory:

1. **See what the workflows produce** before spending an hour on the firm interview.
2. **Catch schema drift.** `scripts/demo-check.sh` runs every workspace gate against
   both demos — including the check that the single-brand layout stays untouched by
   multi-brand features — so a change that breaks a file shape fails in CI instead of
   failing on a user's first real proposal.

```bash
scripts/demo-check.sh
```

## What `demo-group/` adds

The group demo does not repeat the single-brand story. It shows only what changes
with a second brand:

| File | What to notice |
|------|----------------|
| `firm/brands/{brand}/` | Two brand homes is what switches the mode — there is no config flag; each holds `!_brand.md` plus the brand's `services/`, `icp/`, `proof/`, `channels/` |
| `marketing/content/{brand}/…`, `sales/opportunities/{brand}/…` | Working pipelines keep their Maister areas, with the `{brand}/` segment directly under the entity root; frontmatter stays bare slugs |
| `firm/people/rhea-alcott.md` | One marketing lead, `brands: all` — the shared team made explicit |
| `firm/brands/{brand}/channels/…` | Each brand's own distribution surfaces — URL, what to publish, how (Buffer/CMS/mailing tool), and the schedule; both brands' queues run by the same person |
| `firm/brands/bramblegate/proof/harrowmere-erp-cutover.md` | The path names who delivered; `cross_brand: true` is the client's explicit permission for the sibling brand to cite it |
| `firm/brands/ledgerline/positioning/all.md` | A brand-wide positioning record replacing the `positioning:` line in `!_brand.md`; its one difference is proven by the sibling brand's record, cited as `bramblegate/{slug}` |
| `firm/brands/bramblegate/positioning/erp-integration.md` | A service-level record; with no `all.md`, the brand's `positioning:` line stays as the fallback |
| `sales/opportunities/ledgerline/…/proposal.md` | A retainer brand citing the project brand's result via the qualified `bramblegate/{slug}` proof ref, with attribution — the cross-brand rule in action |
| `clients/harrowmere-distribution/!_account.md` | **One** account for a client bought from both brands: `brands: [...]`, `services` in qualified `{brand}/{slug}` form |
| `pdca/retainer-attribution/README.md` | A brand-scoped measurement area with a person-slug `owner` |

The account file is the payoff: the win recorded in `outcome.md` came from a QBR
ask, not outbound — the cross-brand expansion the shared client base exists to
surface.

## Read it in this order

The files in `demo-firm/` follow one engagement from positioning to measurement.
Reading them in order is the fastest way to understand how the folders connect.

| # | File | Skill that writes it | What to notice |
|---|------|---------------------|----------------|
| 1 | `firm/profile.md` | `firm-context` | Every other skill reads this first |
| 2 | `firm/services/supervisor-training.md` | `marketing-service` | `service_type: project` decides which pricing model a proposal may use |
| 3 | `marketing/icp/mid-market-manufacturing.md` | `marketing-icp` | `buying_mode: reactive` drives tone everywhere downstream |
| 4 | `marketing/icp/personas/operations-director-mid-market-manufacturing.md` | `marketing-icp` | The ICP is a company; the persona is a person inside it |
| 5 | `firm/proof/northwind-supervisor-programme.md` | `sales-outcome-log` (`backfill`) | Three independent permission flags, and `verified: true` per metric |
| 6 | `firm/positioning/all.md` | `marketing-positioning` | Alternatives first; one difference proven by item 5, one dropped for lack of proof |
| 7 | `marketing/content/ideas/blog_post--problem--*.md` | `marketing-content-ideas` | Filename encodes type and buying stage for scanning at volume |
| 8 | `marketing/content/drafts/blog/*.md` | `marketing-content-blog-post` | Answers the idea's `buyer_question` in the first paragraph; `.sources.md` and `.review.md` beside it carry the evidence and the review |
| 9 | `sales/opportunities/northwind-packaging--supervisor-training--2026-05/!_discovery.md` | `sales-discovery-brief` | `brief_quality: strong` is what unlocks a proposal |
| 10 | `.../proposal.md` | `sales-proposal` | Out of scope, Assumptions, and Change control are mandatory and non-empty |
| 11 | `.../outcome.md` | `sales-outcome-log` (`close`) | The win creates a proof **stub**, not a result |
| 12 | `firm/proof/northwind-second-plant.md` | `sales-outcome-log` | The honest post-win state: flags `false`, `metrics` empty |
| 13 | `clients/northwind-packaging/!_account.md` | `client-onboarding` | Named contacts with roles, `mrr_band` instead of money |
| 14 | `clients/northwind-packaging/onboarding.md` | `client-onboarding` | The success definition is in the client's words |
| 15 | `clients/northwind-packaging/qbr/2026-Q2.md` | `client-qbr` | One commitment marked *not delivered*, with the cause attributed to the firm |
| 16 | `pdca/content-to-pipeline/README.md` | `firm-pdca-setup` | One metric is `waiting`, because its source of truth does not exist |
| 17 | `pdca/content-to-pipeline/cycles/2026-W29--*.md` | `firm-pdca-cycle` | Acceptance criteria dated before the Do Log; outcome row is `N/D` |
| 18 | `pdca/content-to-pipeline/scoreboard.md` | `firm-pdca-cycle` | Append-only rows, one per metric checked, matching the cycle's Check table |

`evals.md` and `errors.md` in the PDCA area complete that folder's required shape.

Then read the ads test. It starts where the files above stop: they show the firm on
20 July 2026, the ads run from 24 August to the first days of November.

| # | File | Skill that writes it | What to notice |
|---|------|---------------------|----------------|
| 19 | `marketing/ads/google/supervisor-training-search/campaign.md` | `marketing-google-ads` | The go/no-go passes in the expected case and fails in the worse one, and says so |
| 20 | `…/keywords.md`, `…/ads.md` | `marketing-google-ads` | A paused keyword stays in the table; every ad line has a character count and a claim source |
| 21 | `…/runs/run-01--first-test.md` | both ads skills | Decision rules dated before launch; 912.40 EUR for one qualified enquiry, recorded without excuses |
| 22 | `sales/opportunities/coldbrook-components--…/!_discovery.md` | `sales-discovery-brief` | `source_ref` ties the enquiry to the run that paid for it |
| 23 | `marketing/ads/google/learnings.md` | `marketing-google-ads-review` | Four rules, each with its evidence and strength |
| 24 | `…/runs/run-02--in-house-keywords.md` | `marketing-google-ads` | Still running. Names each learning it uses and changes one thing |

## What the demo is deliberately showing

- **A stub next to a filled record.** Item 12 is empty on purpose. A win produces a
  stub, and a stub nobody returns to is the documented failure mode of the proof
  library. Item 5 is what one looks like after a human confirmed the numbers.
- **Three permission flags that are not interchangeable.** `client_public` governs
  naming, `quote_approved` governs quoting, `usable_publicly` governs public material.
  The demo's public record sets all three; the stub sets none.
- **A difference that did not make the cut.** The positioning record drops "the
  same trainer from the first floor walk to the handover" because no proof record shows
  what it changed. A difference without proof is a claim.
- **A missed commitment.** The QBR marks one item not delivered and says it was the
  firm's fault. A review where everything went well is not a review.
- **A metric that cannot be measured.** The PDCA area leaves the outcome metric
  `waiting` and the cycle's outcome row `N/D`, because no source of truth exists yet.
  Missing data is not success.
- **An ads test that did not prove anything about profit.** Run 01 spent 912.40 EUR of a
  980 EUR cap and brought 157 clicks, 5 enquiries, and 1 qualified one. The keyword the
  plan relied on attracted people looking for a personal certificate, and three weekly
  checks were missed while 53% of the visible spend went to such searches. The file calls
  the evidence on profit `weak` and the evidence on searches `direct`, and run 02 is built
  on the second.
- **A planning error, named as one.** Two of three planned drafts never started
  because the ideas behind them did not exist. The cycle closes `change`, not "try
  harder".

## Dates

Committed dates are fixed ISO dates so the story reads consistently. Three fields are
compared against *today* by `scripts/validate-account.sh` — `reviewed_at`,
`last_contact`, and `renewal_date` — so a committed date would eventually make this
account look stale and fail the account gate on its own. `scripts/demo-check.sh`
validates a copy in `tmp/` with those three fields shifted to be relative to today.
The offsets live in that script and nowhere else.

## Changing the demo

If a validator or a file schema changes, update the demo in the same pull request.
`scripts/demo-check.sh` runs on every PR, so a stale demo fails CI rather than rotting
quietly — see [CONTRIBUTING.md](../CONTRIBUTING.md).
