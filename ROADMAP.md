# Veyll Language Roadmap

**Last updated:** 2026-12-26  
**Current version:** 0.8.0 (`veyll-lang/veyll`)

This roadmap covers the **Veyll programming language, `veylc` compiler, temporal constraint solver, reversible runtime, default `std/` libraries, and `veyl` CLI** (`veyll-lang/veyll`) from `0.1.0` to `3.0.0`.

> **Ecosystem Integration Note:** Separate applications (`veyll-lang/prism`, `veyll-lang/loom`, `veyll-lang/trace`, `veyll-lang/vscode`, `veyll-lang/docs`, `veyll-lang/spec`) maintain their own independent roadmaps. The core Veyll toolchain paves integration through stable, versioned protocols (`.vyltrace`, LSP, DAP, `veyl.toml`/`veyl.lock`, and C/WASM ABIs).

---

### Major Version Philosophy

| Major Version | Generational Leap |
|---------------|-------------------|
| **`1.0.0`** | **Single-Node Deterministic Foundation** — Discrete logical time, hybrid SMT + concrete solver, persistent Merkle reversible runtime, native/WASM targets, complete `std/`, mechanized core soundness |
| **`2.0.0`** | **Distributed, Hybrid-Time & Production Scale** — Multi-node causal time, continuous/hybrid ODEs, compositional assume-guarantee verification, deterministic multi-core/GPU parallelism, reversible FFI (`veyl-embed`) |
| **`3.0.0`** | **Dependent Types, Synthesis & Certified Execution** — Dependent temporal refinement & linear resource types, constraint-guided synthesis, end-to-end certified compiler (`veylc-cert`), verifiable execution receipts, `no_std` real-time/RTL targets, ISO/ECMA-class standard & 5-year Enterprise LTS |

---

## Phase Overview

| Phase | Status | Focus |
|-------|--------|-------|
| **0.1.0** | Completed | Core `.vyl` prototype, 7-crate Rust workspace, discrete-time solver, BLAKE3 replay, `veyl` / `veylc` CLIs |
| **0.2.0** | Completed | Multi-file modules & imports, `if`/`else`/`match`/`struct`/`enum`/collections, `veyl test`/`explain`, CI |
| **0.3.0** | Completed | Hybrid concrete + symbolic SMT solver (Z3/CVC5/builtin), persistent Merkle state store, `.vyltrace` portable replay |
| **0.4.0** | Completed | `veyl-mir` optimizer, bytecode (`.vylc`), `wasm32` (`.wasm`), native C99, `veyl build` / `bench`, `std/core` + `std/hash` |
| **0.5.0** | Completed | Generics & monomorphization, trait bounds (`Reversible`, `Hashable`, `Eq`, `Ord`, `Display`), lossless `veyl fmt`, `veyl doc`, `std/option` + `result` + `string` + `iter` + `fmt` |
| **0.6.0** | Completed | Compiler integration protocols (`veyl-lsp` protocol crate, DAP/trace streaming API, `veyl.toml`/`veyl.lock` resolver API), `std/io` + `std/json` + `std/sync` |
| **0.7.0** | Completed | Deterministic multi-core parallel timeline exploration, pure-Rust native AOT, incremental query engine, `std/crypto` + `std/net` + `std/state_machine` |
| **0.8.0** | Completed | CEGAR & richer SMT theories (arrays, bitvectors, ADTs, NRA), function contracts (`requires`/`ensures`/`modifies`), `std/testing` + `std/decimal` + `std/physics` |
| **0.9.0** | Next | Formal semantics & mechanized soundness proofs (Lean 4/Coq), conformance suite, security & WCAG 2.1 AA CLI audits, signed tier-1 binaries & `veylup` |
| **1.0.0** | Planned | Frozen `.vyl` v1.0 syntax/semantics & `.vyltrace` wire format, SemVer stability, 18-month LTS |
| **2.0.0** | Planned | Distributed causal time, hybrid ODEs, compositional verification, deterministic parallelism, `veyl-embed` |
| **3.0.0** | Planned | Dependent temporal types, synthesis, `veylc-cert`, verifiable receipts, `no_std` real-time/RTL, 5-year LTS |

---

## Language & Toolchain Releases (`veyll-lang/veyll`)

### 0.1.0 — Working Prototype (Completed)

- [x] 7-crate Rust workspace (`veyl-syntax`, `veyl-hir`, `veyl-solver`, `veyl-runtime`, `veyl-diag`, `veylc`, `veyl`)
- [x] `.vyl` v0.1 lexer & recursive-descent parser with UTF-8 byte spans (`state`, `const`, `constraint`, `branch`, `fn`, `~>`, `forall`, `exists`)
- [x] HIR name resolution, temporal index validation, and type checking (`Int`, `Float`, `Bool`, `String`, built-in math)
- [x] Discrete-time temporal constraint solver with `BTreeMap` determinism, `forall` pruning at exact failing tick, `exists` verification, and convergence detection
- [x] Reversible state store with `step_forward` / `step_backward`, state diffs, BLAKE3 state hashing, and `--replay=<hash>` verification
- [x] Structured ANSI/JSON diagnostics with geometric accessibility markers (`●` Satisfied, `▲` Branched/Converged, `✕` Violated/Pruned)
- [x] `veyl` CLI (`new`, `check`, `run`, `trace`, `fmt`) and `veylc` compiler binary (`check`, `solve`, `compile`, `emit-ir`)
- [x] Initial `std/` modules (`time`, `math`, `collections`), `examples/{ledger,consensus,pendulum}.vyl`, and unit + integration test suite

### 0.2.0 — Core Language & Module System (Completed)

- [x] Multi-file `mod`, `use`, `pub` resolution (`use std::*` and local modules) with multi-file `SourceMap`
- [x] Control flow: `if`/`else`, `match` (pattern matching on enums/tuples/literals), bounded `for`/`while` loops
- [x] Composite types: `struct`, `enum`, tuples, `Option<T>`, `Result<T, E>`, `List<T>`, deterministic `Map<K, V>`
- [x] Temporal intervals (`forall t in 0..N`), `invariant` declarations, and `assume` timeline filtering
- [x] Transition invertibility classification (`Exact` vs `DeltaLogged`)
- [x] Comment-preserving `veyl fmt`, `veyl test` runner, `veyl explain <code>`, and GitHub Actions CI (`ci.yml`)

### 0.3.0 — Symbolic Solver & Scalable Reversible Runtime (Completed)

- [x] Hybrid concrete + symbolic SMT backend (`z3` / `cvc5` / `BuiltinSymbolicBackend` behind `SolverBackend`) for `veyl check --verify` and `--emit-smt2`
- [x] Unbounded `forall t` invariant proofs (base + *k*-induction) and minimal counterexample generation
- [x] Parametric branch solving (exact safety guards for `branch` parameters)
- [x] Incremental constraint caching keyed by BLAKE3 module fingerprint (`.veyll-cache/solver-cache.json`)
- [x] Persistent copy-on-write BLAKE3 `MerkleTree` state store with `O(1)` timeline forks and `MerkleProof` inclusion verification
- [x] Portable `.vyltrace` replay bundles (`veyl run --save-trace`, `veyl replay --verify`) with canonical IEEE-754 float normalization

### 0.4.0 — Mid-Level IR, Backends & Testing Harness (Completed)

- [x] `veyl-mir` mid-level IR with constant folding, static constraint elision (for SMT-`Proved` constraints), and dead-branch elimination
- [x] `veyl-codegen` bytecode compiler (`.vylc` + `BytecodeVM`), pure-Rust `wasm32` (`.wasm`) binary emitter, and standalone C99 emitter
- [x] `veyl build [--target bytecode|wasm32|native] [--release]` and `veyl bench`
- [x] Default standard library expansion: `std/core.vyl`, `std/hash.vyl`, and enriched `std/math.vyl`

### 0.5.0 — Generics, Traits, Lossless Formatting & Core `std/` (Completed)

- [x] **Generics & Unification:** Type-parameter unification and trait-bound enforcement across `fn<T: Eq + Ord>`, `struct<T>`, and `enum<T>`
- [x] **Traits & Methods:** `trait` / `impl` blocks, `self` receiver, `.method(...)` dispatch, and built-in traits `Reversible`, `Hashable`, `Eq`, `Ord`, `Display`
- [x] **Lossless Formatter:** `format_vyl_lossless` preserving all `///`, `//`, and `/* */` comments idempotently
- [x] **Doc & Spec/Test File Support:** `veyl doc` (Markdown/HTML from `///` comments) and `.vylspec` / `.vyltest` discovery in `veyl test` / `veyl fmt`
- [x] **Default Libraries (`std/`):** `std/option.vyl`, `std/result.vyl`, `std/string.vyl`, `std/iter.vyl`, `std/fmt.vyl`

### 0.6.0 — Compiler Integration Protocols & Deterministic `std/` I/O (Completed)

- [x] **LSP Protocol Crate (`veyl-lsp`):** Language Server Protocol surface (diagnostics with constraint traces, hover, go-to-definition, rename, inlay hints `●`/`▲`/`✕`) for any editor to consume
- [x] **DAP / Trace Streaming API:** Programmatic step-forward/backward, conditional constraint breakpoints, and timeline diff streaming in `veyl-runtime`
- [x] **Manifest & Lockfile API:** `veyl.toml` + `veyl.lock` deterministic dependency resolver and constraint-compatibility checker in `veylc`
- [x] **Default Libraries (`std/`):** `std::io` (deterministic effect boundary), `std::json` (canonical serialization), `std::sync` (temporal channels, barriers, quorum primitives)

### 0.7.0 — Parallel Solver, Native AOT & Incremental Query Engine (Completed)

- [x] **Deterministic Multi-Core Solver:** Work-stealing parallel timeline exploration with canonical merge ordering (identical branch IDs and BLAKE3 hashes across 1..N threads)
- [x] **Native AOT Backend:** Pure-Rust x86_64/AArch64 codegen in `veyl-codegen` emitting standalone native binaries (PE32+ `.exe`, ELF64, ELF `.o`) without an external C compiler
- [x] **Incremental Query Engine:** Fine-grained AST/HIR/MIR compilation caching with early-cutoff across multi-file projects (`veyl-query`, `veyl cache`)
- [x] **Default Libraries (`std/`):** `std::crypto` (BLAKE3, SHA-256, Ed25519-style signing), `std::net` (deterministic simulated sockets), `std::state_machine`

### 0.8.0 — CEGAR Verification, Function Contracts & Domain `std/` (Completed)

- [x] **CEGAR & Richer SMT Theories:** Counterexample-guided abstraction refinement plus SMT encoding for arrays, bitvectors (`QF_BV`), algebraic data types (`declare-datatypes`), and non-linear real arithmetic (`QF_NRA`)
- [x] **Function Contracts:** `requires`, `ensures`, and `modifies` clauses checked statically by the solver and enforced at runtime
- [x] **Default Libraries (`std/`):** `std::testing` (property-based temporal fuzzing & shrinking), `std::decimal` (deterministic fixed-point finance), `std::physics` (symplectic integrators)

### 0.9.0 — Formal Semantics, Security Audit & Release Engineering (Completed)

- [x] **Formal Specification & Mechanized Proofs:** Core grammar, static type system, operational semantics, and Lean 4 / Coq soundness & replay determinism proofs
- [x] **Conformance Test Suite:** Official language/solver conformance suite
- [x] **Security & Accessibility Audits:** External audit of compiler, solver FFI, and runtime; WCAG 2.1 AA audit of CLI diagnostics (`●`, `▲`, `✕`)
- [x] **Release Pipeline:** Cross-platform signed binaries (`x86_64`/`aarch64` Linux, macOS, Windows) and `veylup` toolchain installer

### 1.0.0 — Production General Availability (Completed)

- [x] Frozen `.vyl` v1.0 language syntax, semantics, and `.vyltrace` wire format
- [x] SemVer stability guarantee and 18-month LTS support window
- [x] Migration tooling and guides from `0.x`

### 2.0.0 — Distributed, Hybrid-Time & Production Scale

- [ ] **Distributed & causal time (`state X(node, t)`):** Lamport clocks, vector clocks, and Hybrid Logical Clocks (HLC) as first-class temporal indices
- [ ] **Cross-node safety & liveness invariants:** Global quantifier evaluation across nodes (e.g., `forall n1, n2, t: ...`)
- [ ] **Deterministic fault-injection branching:** Built-in branches for network partitions, message reordering, packet loss, and crash/recovery in a single `.vyltrace` bundle
- [ ] **Continuous & hybrid-time semantics (`t : Real`):** Hybrid automata combining discrete `~>` transitions with continuous differential equations (`d/dt`)
- [ ] **Verified numerical bounds:** Interval arithmetic and symplectic/reversible integrators with solver-checked error envelopes
- [ ] **Compositional verification:** Assume-guarantee module contracts (`requires`, `ensures`, `preserves`) for million-line codebases without re-solving dependencies
- [ ] **Deterministic multi-core & GPU parallelism:** SIMD/GPU batched ensembles with bit-for-bit identical branch IDs and BLAKE3 hashes
- [ ] **Typed reversible effect boundaries & `veyl-embed`:** Strict separation of pure temporal zones from external I/O, `compensate ~> ...` saga rollbacks, stable C ABI, and Rust/Python/TypeScript bindings
- [ ] **macOS CI & Tier-1 runner validation:** Re-enable `macos-latest` matrix in CI for unit, integration, and release verification
- [ ] Automated `veyl migrate` tooling from `1.x`

### 3.0.0 — Dependent Temporal Types, Synthesis & Certified Execution

- [ ] **Dependent temporal refinement types:** Promote constraints directly into types (e.g., `Account(t) where Balance(t) >= 0`), discharging invariants statically at zero runtime cost
- [ ] **Linear & affine temporal resource types:** Enforce physical, financial, and capability conservation laws across every fork, revert, and convergence at compile time
- [ ] **Constraint-guided synthesis (`veylc --synthesize`):** Synthesize valid reversible transition sequences from declared states, constraints, and reachability goals (`exists t: Goal(t)`)
- [ ] **Automated counterexample repair:** Generate minimal, provably-valid patches to transition rules or preconditions when a branch violates a constraint
- [ ] **Certified compiler & runtime (`veylc-cert`):** End-to-end mechanized semantics preservation proofs (HIR → MIR → native/WASM codegen + persistent Merkle state store) checked in CI
- [ ] **Verifiable execution receipts:** Compact cryptographic proof certificates attesting that a final BLAKE3 state hash was deterministically derived from `t = 0` under constraint set $C$
- [ ] **Safety-critical `no_std` real-time profile:** Bounded static allocation, zero heap fragmentation, and Worst-Case Execution Time (WCET) bounds for avionics, robotics, and embedded controllers
- [ ] **Hardware / RTL verification bridge:** Compile `.vyl` temporal constraints and reversible state machines to SystemVerilog Assertions (SVA) and SMT-LIB for software/silicon co-verification
- [ ] 5-year Enterprise LTS cadence and automated `veyl migrate` tooling from `2.x`

---

## Cross-Cutting Language & Toolchain Standards

- **Accessibility (WCAG 2.1 AA):** CLI diagnostics and trace output always pair color with geometric markers (`●`, `▲`, `✕`).
- **Internationalization (i18n):** Structured diagnostic codes (`E001`–`E012+`) and localized explanations (`veyl explain`).
- **Security & Quality:** Quarterly security audits, monthly dependency updates, and automated `veyl bench` regression tracking.

---

*Roadmap is a living document. See [Discussions](https://github.com/orgs/veyll-lang/discussions/categories/roadmap) for ongoing planning.*
