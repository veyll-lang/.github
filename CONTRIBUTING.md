# Contributing to Veyll

Thank you for contributing to Veyll. This guide covers contributing across all repositories in the `veyll-lang` organization.

## Table of Contents

1. [Getting Started](#getting-started)
2. [Development Workflow](#development-workflow)
3. [Repository-Specific Guidelines](#repository-specific-guidelines)
4. [RFC Process](#rfc-process)
5. [Code Standards](#code-standards)
6. [Testing Requirements](#testing-requirements)
7. [Review Process](#review-process)

## Getting Started

### Prerequisites

- **Rust** 1.80+ (for `veyll`, `trace`, `veylc`)
- **Node.js** 20+ (for `prism`, `loom`, `vscode`, `docs`)
- **Python** 3.11+ (for `spec` tooling)
- **Git** 2.40+

### Clone the Repository

```bash
# Core language (contains veylc, solver, runtime, stdlib, veyl CLI)
git clone https://github.com/veyll-lang/veyll.git

# Other repositories
git clone https://github.com/veyll-lang/prism.git
git clone https://github.com/veyll-lang/loom.git
git clone https://github.com/veyll-lang/trace.git
git clone https://github.com/veyll-lang/spec.git
git clone https://github.com/veyll-lang/docs.git
git clone https://github.com/veyll-lang/vscode.git
```

### First Contribution

1. Read this guide and the [Code of Conduct](CODE_OF_CONDUCT.md)
2. Find a `good first issue` label on any repository
3. Fork the repository and create a feature branch
4. Make your changes following the standards below
5. Open a pull request using the [PR template](.github/PULL_REQUEST_TEMPLATE.md)

## Development Workflow

### Branch Naming

```
type/component-short-description

Examples:
feat/veylc-temporal-match
fix/trace-replay-hash
docs/spec-constraint-kinds
rfc/lang-temporal-generics
```

### Commit Messages

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
type(scope): concise summary

Longer description if needed.

Closes #123
```

Types: `feat`, `fix`, `docs`, `refactor`, `perf`, `test`, `chore`, `ci`, `build`

### Pull Requests

- Target `main` branch
- Fill out the PR template completely
- Ensure all CI checks pass
- Request review from component maintainers
- Address all review comments before merge

## Repository-Specific Guidelines

### veyll-lang/veyll (Core)

| Area | Guidelines |
|------|------------|
| **Compiler (veylc)** | Preserve deterministic compilation; no non-deterministic proc macros; error messages must include source spans |
| **Constraint Solver** | Soundness first; every new constraint kind needs formal semantics; incremental solving must preserve replay hashes |
| **Runtime** | Zero-cost abstractions where possible; all state transitions reversible; structured logging with `tracing` |
| **Standard Library** | Pure functions preferred; temporal APIs explicitly marked; no hidden side effects |
| **CLI (veyl)** | Consistent flags across subcommands; machine-readable JSON output for all commands |

### veyll-lang/prism (IDE)

- Frontend: React + TypeScript, Vite
- Language server integration via LSP
- Timeline visualization must be deterministic
- Respect `prefers-reduced-motion`

### veyll-lang/loom (Registry)

- Package format: `vylpkg` (deterministic tarball + constraint manifest)
- Index updates must be atomic
- Constraint compatibility verified on publish

### veyll-lang/trace (Debugger)

- Replay engine: deterministic, single-threaded by default (`trace-core`)
- Timeline hashes: BLAKE3 Merkle roots over canonical state representations (with IEEE-754 normalization)
- Frontends: Headless CLI (`veyl-trace`), Ratatui TUI, DAP (`veyl-trace-dap`), and offline Web Inspector (`veyl-trace serve`)

### veyll-lang/spec (Specification)

- Written in Markdown with embedded formal notation
- All semantics changes require spec updates
- Verification conditions generated from spec

### veyll-lang/docs (Documentation)

- MDX with custom components for `.vyl` snippets
- Runnable examples via `veylc --playground`
- Versioned per language release

### veyll-lang/vscode (Extension)

- Language client via `vscode-languageclient`
- Inlay hints for constraint states
- Timeline gutter visualization

## RFC Process

Substantial changes to the language, specification, or core architecture require an RFC.

### When an RFC is Required

- New language syntax or semantics
- Changes to constraint solver semantics
- Type system modifications
- Runtime/replay behavior changes
- Breaking changes to public APIs

### RFC Lifecycle

1. **Draft**: Open discussion in [Discussions](https://github.com/orgs/veyll-lang/discussions/categories/rfcs)
2. **Proposal**: File RFC issue using [RFC template](.github/ISSUE_TEMPLATE/rfc_proposal.yml) in `veyll-lang/spec`
3. **Review**: 2-week minimum comment period; shepherd assigned
4. **Decision**: Accepted / Rejected / Deferred by maintainer consensus
5. **Implementation**: Tracking issue created; implementation PRs reference RFC

See [RFC Process](https://github.com/veyll-lang/spec/blob/main/RFC_PROCESS.md) for full details.

## Code Standards

### Rust (veyll, trace, loom)

- Edition: 2021
- Style: `rustfmt` (default config)
- Lints: `clippy::pedantic` + `clippy::nursery` (allow-list exceptions documented)
- Minimum MSRV: 1.75 (`veyll`, `trace`) / 1.88 (`loom`)
- Dependencies: Minimal; prefer stdlib; audit with `cargo audit`
- Error handling: `Result`/`Option`; no `unwrap()` in production paths
- Memory & determinism: `#![forbid(unsafe_code)]` in core crates; `BTreeMap`/`BTreeSet` over `HashMap`/`HashSet`
- Logging: `tracing` with structured fields; `error!`/`warn!`/`info!`/`debug!`/`trace!`

### TypeScript (prism, loom, vscode)

- Strict mode: `strict: true`
- Style: `prettier` (single quotes, 2-space, trailing commas)
- Lints: `eslint` with `@typescript-eslint/recommended`
- Types: Explicit return types for public APIs; no `any`
- Testing: `vitest` for unit; `playwright` for E2E

### Python (spec tooling)

- Version: 3.11+
- Style: `ruff` (line-length 100)
- Types: `mypy` strict mode
- Testing: `pytest` with `pytest-asyncio`

### Documentation

- Markdown/MDX with frontmatter
- Code blocks: language-tagged (`vyl`, `rust`, `toml`, `json`)
- Runnable examples: `veylc --playground` compatible
- Cross-references: relative links preferred

## Testing Requirements

### Mandatory for All Changes

| Test Type | Command | Required |
|-----------|---------|----------|
| Unit tests | `cargo test` / `npm test` / `pytest` | Yes |
| Integration tests | `cargo test --test integration` | For runtime/solver changes |
| Deterministic replay | `veyl-trace verify --strict <trace-file>` / `veyl replay --verify <trace-file>` | For veyll/trace changes |
| Constraint verification | `veyl check --verify <file.vyl>` / `loom check` | For solver/loom changes |

### Additional Checks

```bash
# Rust
cargo fmt --check
cargo clippy -- -D warnings
cargo audit
cargo test --all-targets

# TypeScript
npm run lint
npm run typecheck
npm test

# Python
ruff check .
mypy .
pytest
```

### Temporal-Specific Testing

For changes affecting temporal semantics:

1. **Timeline hash stability**: Run `trace replay` 10x; all hashes must match
2. **Branch equivalence**: Semantically equivalent programs produce isomorphic timeline graphs
3. **Reversibility**: Every forward step has a valid backward step
4. **Constraint soundness**: Solver never returns SAT for UNSAT constraints

## Review Process

### Review Criteria

1. **Correctness**: Does the code do what it claims? Are temporal semantics preserved?
2. **Specification alignment**: Does implementation match spec? Spec updated if needed?
3. **Testing**: Adequate coverage? Deterministic replay verified?
4. **Performance**: No regressions without justification? Benchmarks for perf claims?
5. **Security**: No new attack vectors? Dependencies audited?
6. **Maintainability**: Clear structure? Good error messages? Documentation?

### Review Timeline

- First review: Within 3 business days
- Follow-up: Within 2 business days
- Stale PRs: Closed after 30 days of inactivity

### Merge Requirements

- All CI checks passing
- At least one maintainer approval
- No unresolved review comments
- Branch up to date with `main`

## Security

See [SECURITY.md](SECURITY.md) for vulnerability reporting and supported versions.

## License

By contributing, you agree that your contributions will be licensed under the project's dual license ([MIT](LICENSE-MIT) OR [Apache-2.0](LICENSE-APACHE)).