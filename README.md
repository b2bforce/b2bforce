<div align="center">

# B2BForce

**Skills + workspace for AI agents in B2B service firms**

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Support](https://img.shields.io/badge/support-b2bforce.ai-blueviolet.svg)](https://www.b2bforce.ai)

_MIT · the method is public_

[b2bforce.ai](https://www.b2bforce.ai) | [Author: Grzegorz Bartman](https://www.bartman.pl) | [Workspace docs](docs/WORKSPACE.md)

</div>

# What is B2BForce?

**This is the method behind [B2BForce](https://www.b2bforce.ai).** We run
marketing for B2B service firms with AI agents, and these are the rules they follow: how
they research buyers' questions, write content, check facts, and measure results. Read
it to see [how we work](https://www.b2bforce.ai/en/our-method/), or clone it and do it
yourself.

It is a ready-to-run set of **Agent Skills** and a **`workspace/`** built for **B2B service
firms** — agencies, consultancies, training firms, and similar businesses that sell
expertise, not a product. Clone the repo, run the agent on your data, keep the code.
**No subscription, no vendor lock-in.**

It is **not a hosted SaaS app**. There's nothing to sign up for. You clone this
repo into your own git repository, personalize it for your firm, and run AI workflows
in your agent with full code and data ownership.

## The problem it solves

- **Generic AI skills break your workflow.** Most agent skills are built for B2C
  products, solo creators, or enterprise IT. They don't know what a client retainer
  looks like, how you write a brief, or what "deliverable" means in your context.
- **You spend more time fixing the output than doing the work.** The skill generates
  something that isn't wrong — it just doesn't fit. The automation creates more work,
  not less.
- **The fix: skills written for B2B service firms.** Not adapted — purpose-built.
  Every skill is modeled on how agencies, consultancies, and training firms actually work:
  client briefs, project scopes, billing cycles, handoff docs.

## Who it's for

B2B service firms. You sell expertise, win on reputation, deliver through people, and
grow on client relationships. Good fits:

- Agencies — marketing, creative, growth
- Consultancies and advisory firms
- Training and recruitment firms
- Law, accounting, and tax firms
- Design and product studios
- Solo operators and fractional execs

For multi-team setups, stricter governance, or production
agent operations across many users and systems, this repo can still be useful as
a skills/workspace foundation — but it is worth considering a more structured
agent platform and implementation approach, such as
[Droptica Open Agent Hub](https://www.droptica.ai/services/open-agent-hub/).

## What's inside

**`workspace/`** maps to active workflows plus shared
context every skill reads before it runs:

| Folder | Job | What it does |
|--------|-----|--------------|
| `marketing/` | **Get known** | Define your ideal client; generate blog posts, case studies, LinkedIn/X posts, and SEO landing pages; test Google Ads with a spending cap and a written record of every run — output to your repo, not someone else's cloud |
| `sales/` | **Win clients** | Prospecting, discovery briefs, bid/no-bid calls, proposals with enforced scope boundaries, and win-loss records that make your win rate computable |
| `clients/` | **Keep and grow them** | Won accounts: a written definition of what success means, day 14/30/90 checkpoints for the window where most churn happens, expansion plans, QBRs, and a portfolio health sweep |
| `intelligence/` | **Watch the market** | Track competitors, snapshots, changes, and weekly digests as repo files — plus whether ChatGPT, Claude, Gemini, and Perplexity actually name your firm when a buyer asks |
| `firm/` | **Shared context** | Your services, positioning, guardrails, and a library of verified client proof — every skill reads the same firm facts, and none may invent a client result |
| `pdca/` | **Know if it worked** | Baseline, target, measured result, and an explicit decision per cycle — the scoreboard is a table in your repo, not a dashboard subscription |

The first five areas follow David Maister's
[*Managing the Professional Service Firm*](https://en.wikipedia.org/wiki/Managing_the_Professional_Service_Firm)
framework: market your expertise, win clients, keep them, and watch the market.
Maister's point is that delivered quality *is* the marketing engine — which is why
`sales/` stops at the win and `clients/` picks it up there. `pdca/` cuts across all of
them, and is where you find out whether any of it worked.

Plus **40 Agent Skills** — firm context, competitor monitoring & discovery, weekly intel
reports, answer-engine visibility tracking, company/service/ICP setup, positioning per firm, department, or service, content ideas,
4 content draft types, sourced claims with four independent review passes (factcheck,
consistency, deslop, fresh-reader test), SEO research, GEO placement, landing page
pipelines, Google Ads from the first go/no-go to recorded learnings, prospecting,
a discovery → proposal → win-loss pipeline, client onboarding through QBRs and portfolio
health, a PDCA measurement loop, and 4 tool wrappers (Firecrawl, DataForSEO, Exa,
WeasyPrint for print-ready PDFs).

One of those replaces a product category. AI-visibility SaaS runs a few hundred dollars
a month to tell a firm whether answer engines recommend it; the same job here is a
prompt panel in `workspace/`, a few dollars a month of API calls, and a history the firm
owns.

Content type rules: [docs/content-generation.md](docs/content-generation.md)

## Quickstart

**Step 0** — See what it produces: [`examples/demo-firm/`](examples/demo-firm/) is a
fictional training firm carried through one full engagement — positioning, ICP, a blog
draft, discovery, proposal, the win, the client account, a QBR, and a closed PDCA
cycle. It reads in five minutes and costs nothing. Start with
[examples/README.md](examples/README.md). If your firm sells under **more than one
brand**, also read [`examples/demo-group/`](examples/demo-group/) — a fictional
two-brand group showing the multi-brand layout: per-brand services, ICPs, and
content, with one shared client base and team.

**Step 1** — Clone:

```bash
curl -fsSL https://raw.githubusercontent.com/b2bforce/b2bforce/main/scripts/bootstrap.sh | bash
# or manually:
git clone git@github.com:b2bforce/b2bforce.git ../my-firm-workspace && cd ../my-firm-workspace
```

**Step 2** — Paste the setup prompt into [Cursor](https://cursor.com), Claude Code, or Codex:

```
Set up B2BForce skills + workspace for my professional service firm in this repo.
Follow docs/SETUP-PROMPT.md — start the firm interview now.
```

**Step 3** — The agent runs the firm interview and personalizes your `workspace/`;
`workspace/firm/profile.md` starts as a template and is filled during setup.
You fill `.env` locally (never paste API keys in chat).

**Step 4** — Generate ICP + buyer personas for a service first, then run content
ideas, drafts, prospecting, or monitoring.

**Step 5** — Record your two or three best past client results with
`sales-outcome-log` in `backfill` mode. Case studies and proposals cannot cite proof
that is not written down, and this is what unblocks them.

**Step 6** — Open an account for each active client with `client-onboarding`, then run
`scripts/validate-account.sh`. It will tell you which clients have no written
definition of what success means — usually most of them, and it is the strongest
leading indicator for whether they renew.

**Step 7** — Set up one PDCA area with `firm-pdca-setup` so the work you just
generated gets measured against a baseline instead of assumed to be working.

For the full bootstrap checklist, see [docs/SETUP-PROMPT.md](docs/SETUP-PROMPT.md).

## Prerequisites

- Git
- [Cursor](https://cursor.com) / Claude Code / Codex / Windsurf (or compatible [Agent Skills](https://cursor.com/docs/skills) client)
- Optional API keys in `.env` (Firecrawl, DataForSEO, Exa) — see [.env.example](.env.example)
- Optional API wrapper scripts require `curl` and `jq`.

Skills live in `.agents/skills/`. Claude Code reads `.claude/skills/`, a symlink to the
same directory.

**Agent resources:**

| Resource | Purpose |
|----------|---------|
| [docs/SETUP-PROMPT.md](docs/SETUP-PROMPT.md) | Full bootstrap interview + workspace setup |
| [AGENTS.md](AGENTS.md) | Project map for agents (directory, rules, Maister) |
| [.agents/skills/](.agents/skills/) | Agent Skills — workflows (monitoring, ICP, content…) |
| [frameworks/maister/README.md](frameworks/maister/README.md) | PSF framework cheat sheet |

## FAQ

**Is this a hosted SaaS?** No. You clone the repo and run the workflows in your own
agent, on your own machine. Code and data stay with you.

**Do I need paid API keys?** No. You can read the skills and run the basics without
them. Some skills call paid research/scraping tools (Firecrawl, DataForSEO, Exa)
and need a key in your local `.env`. Add only what you need.

**How is it different from a generic AI skills repo?** Generic repos are a pile of
prompts. This is a structure with an opinion — folders and skills mapped to how a B2B
service firm actually operates.

**Which agents does it work with?** Any agent that supports the
[Agent Skills spec](https://cursor.com/docs/skills): Cursor, Claude Code, Codex,
Windsurf.

**We sell under more than one brand — does this work?** Yes. Give each brand a home
directory in `workspace/firm/brands/{brand}/` — its services, ICPs, proof, and
distribution channels live inside it — while content and sales pipelines split into
per-brand segments, and clients, competitors, and the team stay shared. A client
bought from one brand then shows up as an expansion candidate for the other. One
brand: change nothing, the flat layout is the default.
See `examples/demo-group/` and the Brand Scope Gate in [AGENTS.md](AGENTS.md).

**Can I contribute?** Yes — MIT-licensed and public. See [CONTRIBUTING.md](CONTRIBUTING.md)
and run `./validate-skills.sh` before submitting skill changes.

## Want us to run it for you?

The method is free. What we sell is the work: every week someone has to pick the topic,
talk to your expert, check the draft, fix the website, and follow up on enquiries.

- **[Marketing audit](https://www.b2bforce.ai/en/marketing-audit/)** — in
  5 business days we find where your firm loses enquiries and give you a 90-day plan.
- **[Ongoing marketing](https://www.b2bforce.ai/en/ongoing-marketing/)** — content, LinkedIn,
  Google Ads when they make sense, and a first reply to enquiries every month. You
  approve everything before it goes live.

Questions: [contact@b2bforce.ai](mailto:contact@b2bforce.ai). Details:
[docs/services.md](docs/services.md)

## Resources

- [B2BForce](https://www.b2bforce.ai) — marketing with AI for B2B service firms
- [Grzegorz Bartman](https://www.bartman.pl) — author of B2BForce
- [Maister PSF (Wikipedia)](https://en.wikipedia.org/wiki/Managing_the_Professional_Service_Firm)
- [docs/WORKSPACE.md](docs/WORKSPACE.md) — file naming conventions
- [docs/content-generation.md](docs/content-generation.md) — content types, prompts, skill split
- [SECURITY.md](SECURITY.md) — secrets and sensitive workspace data
- [docs/services.md](docs/services.md) — what we do for clients
