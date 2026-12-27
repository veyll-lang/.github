# Governance

## Overview

Veyll is an open-source project governed by a maintainer-led consensus model. This document describes the roles, decision-making processes, and project structure.

## Roles

### Maintainers

Maintainers have write access to repositories and are responsible for:

- Reviewing and merging pull requests
- Triage and prioritize issues
- Guide RFC process
- Ensure project health and direction
- Enforce code of conduct

**Current Maintainers:**

| Repository | Maintainers |
|------------|-------------|
| veyll-lang/veyll | @maintainer1, @maintainer2 |
| veyll-lang/prism | @maintainer3 |
| veyll-lang/loom | @maintainer4 |
| veyll-lang/trace | @maintainer5 |
| veyll-lang/spec | @maintainer6 |
| veyll-lang/docs | @maintainer7 |
| veyll-lang/vscode | @maintainer8 |
| veyll-lang/.github | @maintainer1, @maintainer2 |

Maintainers are listed in each repository's `MAINTAINERS.md` file.

### Contributors

Anyone who submits a merged pull request is a contributor. Contributors are recognized in release notes and the [contributors graph](https://github.com/veyll-lang/veyll/graphs/contributors).

### Security Team

Separate from maintainers. Handles vulnerability reports per [SECURITY.md](SECURITY.md). Contact: **security@veyll.org**.

## Decision Making

### Consensus Model

Decisions are made through **lazy consensus**:

1. Proposal made (PR, RFC, issue)
2. Discussion period (minimum 7 days for RFCs, 3 days for PRs)
3. Maintainers express positions: `+1` (support), `0` (neutral), `-1` (block with reason)
4. If no `-1` from maintainers: **accepted**
5. If `-1` with unresolved concern: **blocked** until resolved

### Escalation

- Technical disagreements: Maintainers discuss; if unresolved, escalate to **steering committee**
- Conduct issues: Code of Conduct enforcement (see [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md))
- Security issues: Security team has final authority

### Steering Committee

For cross-cutting or strategic decisions:

- Composition: 1 maintainer per repository + 1 at-large
- Meets: Monthly (async via Discussions)
- Decisions: Published in meeting notes

## RFC Process

Language and specification changes follow the [RFC process](CONTRIBUTING.md#rfc-process):

1. **Draft** → Informal discussion in Discussions
2. **Proposal** → Formal RFC issue in `veyll-lang/spec`
3. **Review** → 2-week minimum comment period
4. **Decision** → Accepted / Rejected / Deferred by maintainer consensus
5. **Implementation** → Tracking issue; PRs reference RFC

RFCs are the primary mechanism for evolving Veyll's temporal semantics.

## Releases

### Versioning

**Semantic Versioning** (SemVer) with pre-1.0 conventions:

- `0.y.z` — Breaking changes allowed in minor (`y`)
- `1.0.0` — Stable language specification
- Post-1.0: Strict SemVer

### Release Cadence

| Channel | Frequency | Policy |
|---------|-----------|--------|
| Nightly | Daily | `main` branch; unstable |
| Beta | Every 4 weeks | Release branch; feature complete |
| Stable | Every 12 weeks | Tagged release; supported |

### Release Process

1. Release branch cut from `main`
2. Beta period: 2 weeks, bug fixes only
3. Release candidate: `cargo publish --dry-run` / `npm pack --dry-run`
4. Tag: `vX.Y.Z`
5. Publish: crates.io, npm, PyPI, VS Code Marketplace
6. Announce: Blog post, Discord, Discussions, Twitter

## Repository Structure

### Core Repositories (Maintained by Veyll Team)

| Repository | Purpose | Status | License |
| :--- | :--- | :--- | :--- |
| `veyll-lang/veyll` | Language, `veylc` compiler, solver, runtime, stdlib, `veyl` CLI | `1.0.0` GA (LTS) | MIT OR Apache-2.0 |
| `veyll-lang/trace` | Temporal debugger, TUI, DAP, offline web inspector, replay engine | `1.0.0` GA (LTS) | MIT OR Apache-2.0 |
| `veyll-lang/loom` | Package registry, constraint-aware resolver, supply-chain manager | `1.0.0` GA (LTS) | MIT OR Apache-2.0 |
| `veyll-lang/vscode` | Official VS Code extension (`veyll-lang.veyll`) | `1.0.0` GA (LTS) | MIT OR Apache-2.0 |
| `veyll-lang/.github` | Org-wide community health files, templates, brand assets | Active | MIT OR Apache-2.0 |
| `veyll-lang/prism` | Official IDE for `.vyl` & branching timelines | Planned | MIT OR Apache-2.0 |
| `veyll-lang/spec` | Formal specification & verification semantics | Planned | CC-BY-4.0 |
| `veyll-lang/docs` | Official documentation & learning resources | Planned | CC-BY-4.0 |

### Community Repositories

External projects using Veyll branding require approval. See [Brand Guidelines](https://github.com/veyll-lang/brand).

## Adding New Repositories

Propose via RFC in `veyll-lang/spec` with:

- Purpose and scope
- Maintainer commitment
- Resource requirements
- Integration points

Approved by steering committee consensus.

## Funding & Sustainability

Veyll is funded through:

- Corporate sponsorships (GitHub Sponsors, Open Collective)
- Commercial support contracts
- Grants (research, infrastructure)

Funds allocated to:

- Infrastructure (CI, registry hosting, documentation)
- Maintainer stipends (part-time)
- Conference travel, swag
- Security audits

Financial transparency: Annual report published in `veyll-lang/.github`.

## Amendments

This governance document can be amended by:

1. RFC proposal in `veyll-lang/spec`
2. 2-week review period
3. Steering committee consensus
4. Published to all repositories

---

*Last updated: 2026-12-28*