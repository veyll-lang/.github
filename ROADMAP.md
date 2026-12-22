# Veyll Roadmap

**Last updated:** 2026-12-22  
**Current version:** 0.0.0 (pre-release, not yet developed)

This roadmap outlines the planned path from initial development to v1.0 across all Veyll repositories.

> ⚠️ **Note:** Veyll is in the design/planning phase. No code has been written yet. Versions and dates below are aspirational targets, not commitments.

## Phase Overview

| Phase | Target | Focus |
|-------|--------|-------|
| **0.9** | Current | Stabilize core solver, compiler, replay |
| **0.10** | Q1 2027 | Language ergonomics, stdlib, tooling |
| **0.11** | Q2 2027 | Performance, incremental compilation |
| **0.12** | Q3 2027 | Verification, spec completeness |
| **1.0** | Q4 2027 | Stability guarantee, long-term support |

---

## veyll-lang/veyll (Core)

### 0.9.x — Stabilization (Current)

- [x] Temporal constraint solver (SAT/SMT backend)
- [x] Deterministic replay engine
- [x] Basic `.vyl` syntax (fn, let, if, match, temporal blocks)
- [x] `veylc` build/check/test/run
- [x] `veyl` CLI (new, build, run, test, doc)
- [x] Standard library: `core`, `time`, `constraint`
- [ ] **In Progress**: Incremental compilation
- [ ] **In Progress**: Better error messages with constraint traces
- [ ] **In Progress**: WASM target support

### 0.10 — Language Ergonomics (Q1 2027)

- [ ] Temporal `match` expressions (RFC #42)
- [ ] Constraint inference for common patterns
- [ ] `async`/`await` with temporal semantics
- [ ] Pattern matching on timeline states
- [ ] Improved `veylc --playground` integration
- [ ] stdlib: `collections`, `io`, `sync` with temporal APIs

### 0.11 — Performance (Q2 2027)

- [ ] Incremental constraint solving
- [ ] Parallel timeline exploration
- [ ] Compile-time constraint caching
- [ ] Profile-guided optimization for hot timelines
- [ ] Memory-efficient state representation

### 0.12 — Verification (Q3 2027)

- [ ] `veylc --verify` with external provers (Z3, CVC5)
- [ ] Contract annotations (`requires`/`ensures`/`invariant`)
- [ ] Automated proof generation for temporal properties
- [ ] Counterexample-guided abstraction refinement (CEGAR)
- [ ] Spec compliance test suite

### 1.0 — Stability (Q4 2027)

- [ ] Language specification frozen
- [ ] 18-month LTS commitment
- [ ] Migration tooling from 0.x
- [ ] Complete stdlib coverage
- [ ] Formal verification of solver core

---

## veyll-lang/prism (IDE)

### 0.9.x

- [x] `.vyl` syntax highlighting
- [x] LSP integration (hover, goto definition, diagnostics)
- [x] Timeline visualization (static)

### 0.10

- [ ] Interactive timeline scrubbing
- [ ] Constraint solver visualization
- [ ] Branch comparison view
- [ ] Inlay hints for constraint states

### 0.11

- [ ] Time-travel debugging UI
- [ ] Performance profiling for timelines
- [ ] Collaborative editing (CRDT)

### 1.0

- [ ] Plugin API for custom visualizations
- [ ] Offline mode with cached solver

---

## veyll-lang/loom (Registry)

### 0.9.x

- [x] Package publishing (`veyl publish`)
- [x] Constraint manifest format
- [x] Dependency resolution with constraint compatibility
- [x] Web UI: package search, docs

### 0.10

- [ ] Private registries / workspaces
- [ ] Constraint compatibility matrix
- [ ] Automated security scanning
- [ ] Package signing (sigstore)

### 0.11

- [ ] Federated registry support
- [ ] Constraint-based version selection
- [ ] Build caching / binary distribution

### 1.0

- [ ] SLA-backed availability
- [ ] Mirror network

---

## veyll-lang/trace (Debugger)

### 0.9.x

- [x] Deterministic replay engine
- [x] Timeline hash verification (SHA-256)
- [x] CLI: `trace record`, `trace replay`, `trace diff`
- [x] Web UI: timeline graph, state inspection

### 0.10

- [ ] Reverse execution (step backward)
- [ ] Conditional breakpoints on constraints
- [ ] Timeline comparison (A/B testing)
- [ ] Export to perfetto / Chrome DevTools

### 0.11

- [ ] Distributed trace correlation
- [ ] Automated root cause analysis
- [ ] WASM replay in browser

### 1.0

- [ ] Production-grade stability
- [ ] Integration with major observability stacks

---

## veyll-lang/spec (Specification)

### 0.9.x

- [x] Core syntax and typing rules
- [x] Temporal semantics (branching, convergence, reversal)
- [x] Constraint system formalization
- [x] Replay determinism proof sketch

### 0.10

- [ ] Complete standard library specification
- [ ] FFI semantics
- [ ] Concurrency model
- [ ] Memory model

### 0.11

- [ ] Verification condition generation
- [ ] Mechanized proof (Lean/Coq) for core lemmas
- [ ] Conformance test suite

### 1.0

- [ ] Full mechanized verification
- [ ] ISO-style specification document

---

## veyll-lang/docs (Documentation)

### 0.9.x

- [x] Getting started guide
- [ ] Language tour (interactive)
- [ ] Standard library reference
- [ ] CLI reference

### 0.10

- [ ] Constraint modeling patterns
- [ ] Performance tuning guide
- [ ] Migration guides (per version)
- [ ] Video tutorials

### 0.11

- [ ] Advanced temporal patterns
- [ ] Verification tutorial
- [ ] Case studies

### 1.0

- [ ] Complete, versioned documentation
- [ ] Offline/PDF export

---

## veyll-lang/vscode (Extension)

### 0.9.x

- [x] Syntax highlighting
- [x] LSP client
- [x] Basic diagnostics

### 0.10

- [ ] Timeline gutter visualization
- [ ] Constraint state inlay hints
- [ ] Debug adapter for `trace`

### 0.11

- [ ] Notebook interface for `.vyl`
- [ ] Interactive constraint explorer

### 1.0

- [ ] Marketplace publication
- [ ] Full feature parity with Prism

---

## Cross-Cutting Concerns

### All Phases

- [ ] Accessibility (WCAG 2.1 AA) — all UIs
- [ ] Internationalization (i18n) — docs, errors
- [ ] Security audits (quarterly)
- [ ] Dependency updates (monthly)
- [ ] Performance benchmarks (per release)

### Infrastructure

- [ ] CI/CD: GitHub Actions → self-hosted for release signing
- [ ] Documentation: docs.veyll.org (auto-deploy from `docs`)
- [ ] Registry: loom.veyll.org (HA, multi-region)
- [ ] Status page: status.veyll.org

---

## Milestone Tracking

| Milestone | Target Date | Status |
|-----------|-------------|--------|
| 0.1.0 (initial prototype) | TBD | ⬜ Not started |
| 0.2.0 (core solver + compiler) | TBD | ⬜ Not started |
| 0.3.0 (replay + stdlib) | TBD | ⬜ Not started |
| 0.4.0 (IDE + registry) | TBD | ⬜ Not started |
| 0.5.0 (debugger + spec) | TBD | ⬜ Not started |
| 1.0.0 (stable) | TBD | ⬜ Not started |

---

*Roadmap is a living document. All dates are TBD until development begins. See [Discussions](https://github.com/orgs/veyll-lang/discussions/categories/roadmap) for ongoing planning.*