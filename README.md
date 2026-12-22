# veyll-lang/.github

Organisation-wide default repository for **veyll-lang** (https://github.com/veyll-lang).

This repository contains community health files, issue/PR templates, GitHub Actions workflows, and the organisation profile README that appear across all `veyll-lang` repositories.

## Contents

```
.
├── assets/                    # Brand assets (copied from veyll-brand-assets)
│   ├── banner-dark.svg/.png   # GitHub social preview (dark)
│   ├── banner-light.svg/.png  # GitHub social preview (light)
│   ├── logo-horizontal-dark.svg/.png   # Horizontal lockup (dark)
│   ├── logo-horizontal-light.svg/.png  # Monochrome lockup (light)
│   ├── github-avatar.svg/.png           # Org avatar
│   └── badges/               # Flat badges (veylc, constraints, compiler icon)
├── profile/
│   └── README.md             # Org profile README (dark/light via <picture>)
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.yml           # Bug reports with .vyl repro & timeline trace
│   │   ├── feature_request.yml      # Feature proposals with temporal semantics impact
│   │   ├── rfc_proposal.yml         # Language/spec RFC form
│   │   └── config.yml               # Blank issues disabled; links to resources
│   ├── PULL_REQUEST_TEMPLATE.md     # PR checklist: tests, spec, replay, docs
│   └── workflows/
│       └── validate-org-files.yml   # CI: validates YAML, JSON, SVG, links, tokens
├── CODE_OF_CONDUCT.md        # Contributor Covenant v2.1
├── CONTRIBUTING.md           # Cross-repo contribution guide + RFC process
├── SECURITY.md               # Vulnerability disclosure, supported versions, SLA
├── SUPPORT.md                # Help channels (Discussions, Docs, Issues, Discord)
├── GOVERNANCE.md             # Maintainer model, consensus, releases, steering
├── ROADMAP.md                # Phased roadmap v0.9 → v1.0 across all repos
├── LICENSE                   # MIT OR Apache-2.0 dual-license
└── README.md                 # This file
```

## How Org-Wide Defaults Work

GitHub automatically uses files from this repository as defaults for all repositories in the `veyll-lang` organization that don't have their own:

| File | Used By |
|------|---------|
| `profile/README.md` | Organization profile page (github.com/veyll-lang) |
| `.github/ISSUE_TEMPLATE/*.yml` | "New Issue" chooser in all repos |
| `.github/PULL_REQUEST_TEMPLATE.md` | PR description template in all repos |
| `.github/workflows/*.yml` | Runs on all repos (if not overridden) |
| `CODE_OF_CONDUCT.md` | Linked from all repo sidebars |
| `CONTRIBUTING.md` | Linked from PR template and repo sidebars |
| `SECURITY.md` | "Security" tab on all repos |
| `SUPPORT.md` | "Support" links |
| `GOVERNANCE.md` | Project governance reference |
| `LICENSE` | License detection on all repos |

Individual repositories can override any file by placing their own version in their `.github/` directory.

## Brand Assets

Assets in `assets/` are copied from the `veyll-brand-assets` package (see `../veyll-brand-assets/`). They include:

- **SVG + PNG** for all lockups, badges, and social previews
- **Design tokens**: `veyll-tokens.css` (CSS custom properties) and `veyll-tokens.json` (structured tokens)

The profile README uses `<picture>` with `prefers-color-scheme` for automatic dark/light switching.

## Validation

The `validate-org-files.yml` workflow runs on every push/PR to `main` and validates:

- YAML syntax (issue templates, workflows)
- JSON syntax (design tokens)
- SVG syntax (all assets)
- Relative Markdown links (resolve to existing files)
- Issue template structure (required fields, IDs)
- Workflow structure (required fields)
- Asset references in profile README
- Design token completeness (dark/light values)

## Updating Assets

When brand assets are updated in `veyll-brand-assets`:

1. Copy new files to `assets/` (preserving names)
2. Run validation workflow
3. Commit and push

## License

MIT OR Apache-2.0 — see [LICENSE](LICENSE).