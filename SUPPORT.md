# Support

## Where to Get Help

### Official Channels

| Channel | Purpose | Response Time |
|---------|---------|---------------|
| [Documentation](https://docs.veyll.org) | Guides, tutorials, API reference | Self-serve |
| [Language Specification](https://spec.veyll.org) | Formal semantics, verification rules | Self-serve |
| [GitHub Discussions](https://github.com/orgs/veyll-lang/discussions) | Questions, ideas, community help | Community-driven |
| [Issue Tracker](https://github.com/veyll-lang/veyll/issues) | Bug reports, feature requests | Maintainer triage |
| [Discord](https://discord.gg/veyll-lang) | Real-time chat, quick questions | Community-driven |

### Before Asking

1. **Search existing resources**: Documentation, spec, discussions, and issues
2. **Use the right channel**:
   - How-to questions → Discussions or Discord
   - Bug reports → Issue tracker (use [bug template](.github/ISSUE_TEMPLATE/bug_report.yml))
   - Feature proposals → Issue tracker (use [feature template](.github/ISSUE_TEMPLATE/feature_request.yml))
   - Language design → RFC process (see [CONTRIBUTING.md](CONTRIBUTING.md#rfc-process))
3. **Provide context**:
   - Component and version (`veylc --version`, `veyl --version`)
   - Operating system and architecture
   - Minimal reproduction (`.vyl` code, commands run)
   - Expected vs actual behavior

### Getting Help with `.vyl` Code

- Include the **exact code** that fails
- Run with `veylc --trace` and include the timeline output
- Specify the target: `veylc build`, `veylc check`, `veyl run`, `veyl test`

### Getting Help with Constraints

- Describe the constraint system you're modeling
- Show the constraint definitions and expected solutions
- Include solver output: `veylc --solver-debug`

## Commercial Support

For enterprise support, SLA-backed response times, or consulting:

- Email: **enterprise@veyll.org**
- Services: Priority bug fixes, feature development, training, audits

## Community Guidelines

- Be respectful and constructive
- Search before posting
- Use clear, descriptive titles
- Provide minimal reproductions
- Follow up when your issue is resolved

## Contributing to Support

- Answer questions in Discussions
- Improve documentation via PRs to `veyll-lang/docs`
- Triaging issues: reproduce, label, link duplicates
- Mentoring new contributors

## Status & Outages

- [Status Page](https://status.veyll.org) — Loom registry, package downloads, CI
- [GitHub Status](https://www.githubstatus.com) — GitHub platform issues