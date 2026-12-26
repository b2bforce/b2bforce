# Contributing

Thank you for contributing to B2BForce skills + workspace.

## Skill conventions

- Location: `.agents/skills/{kebab-case-name}/SKILL.md`
- Frontmatter: `name` must match folder name; include `description` with trigger phrases
- Keep `SKILL.md` under 500 lines — move details to `references/`
- Prefix by active area: `firm-`, `intel-`, `marketing-`, `sales-`, `client-`. Use
  `sales-` for winning work and `client-` for keeping it. Use `firm-` for
  firm-wide, cross-cutting workflows (`firm-context`, `firm-pdca-*`); `tool-` is
  reserved for thin wrappers around external tools, whether an API (`tool-exa`) or a
  local renderer (`tool-weasyprint`)
- **Content generation:** one skill per content type (`marketing-content-blog-post`, `marketing-content-linkedin-post`, etc.) — see [docs/content-generation.md](docs/content-generation.md). Do not ship a single generic content skill.
- Content **review** is the exception: `marketing-content-sources` and the four review passes are shared by every long-form type, so a new type reuses them instead of adding its own checks.
- Service pages: use `marketing-service-page`. Do not add a separate content landing-page draft skill.
- Hub skill: `firm-context` — all skills should read `workspace/firm/profile.md` first
- Output paths: always document where artifacts go in `workspace/` (see `docs/WORKSPACE.md`)

## Validation

```bash
./validate-skills.sh      # every skill
scripts/demo-check.sh     # every workspace gate, against both demos in examples/
```

All skills must pass before merge. If you change a workspace artifact format, also
run the matching validator in `scripts/` (content readiness, content ideas, content
draft, proposal, client account, Google Ads, PDCA cycle).

**Changing a file schema or a validator means updating `examples/demo-firm/` (and
`examples/demo-group/` for anything brand-related) in the same pull request.**
Those demos are the only fixtures these validators have, and
`scripts/demo-check.sh` runs on every PR. Without this rule the demo drifts from the
schemas it is supposed to demonstrate, and it becomes actively misleading — worse than
having no example at all.

Validators resolve the workspace root from `B2BFORCE_ROOT`, defaulting to
`workspace/`. Keep new path checks relative to it rather than hardcoding `workspace/`,
or the demo stops being checkable.

## Pull requests

1. Fork / branch from `main`
2. Add or update skill + workspace README if output paths change
3. Run `./validate-skills.sh` and `scripts/demo-check.sh`
4. Update `examples/demo-firm/` (and `examples/demo-group/` if brand-related) when a schema or validator changed
5. Open PR with description of workflow and test steps

## License

By contributing, you agree that your contributions will be licensed under the MIT License.
