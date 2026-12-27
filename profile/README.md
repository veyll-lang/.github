<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/veyll-animated-banner-dark.gif" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/veyll-animated-banner-light.gif" />
  <img alt="Veyll — Beyond linear execution." src="../assets/veyll-animated-banner-dark.gif" width="100%">
</picture>

<br><br>

<img alt="veylc v1.0.0" src="../assets/badges/badge-veylc.svg" height="20">
<img alt="constraints verified" src="../assets/badges/badge-constraints.svg" height="20">
<img alt="determinism strict" src="../assets/badges/badge-determinism.svg" height="20">
<img alt="WCAG 2.1 AA" src="../assets/badges/badge-wcag.svg" height="20">
<img alt="MIT / Apache-2.0" src="../assets/badges/badge-license.svg" height="20">

<br><br>

[Veyll](https://github.com/veyll-lang/veyll) · [Trace](https://github.com/veyll-lang/trace) · [Loom](https://github.com/veyll-lang/loom) · [VS Code](https://github.com/veyll-lang/vscode) · [Contributing](../CONTRIBUTING.md) · [Security](../SECURITY.md) · [Governance](../GOVERNANCE.md) · [Code of Conduct](../CODE_OF_CONDUCT.md) · [Support](../SUPPORT.md)

</div>

---

**Veyll** is a temporal constraint-based programming language and deterministic toolchain in which computation is modeled as a structured space of immutable states and branching timelines governed by explicit mathematical invariants.

Rather than treating time as an implicit, destructive side effect—where each statement silently overwrites prior memory—Veyll indexes mutable state by discrete logical time $t$, rejects invalid trajectories at the exact failing tick via a hybrid concrete + symbolic SMT solver, makes backward execution ($t \to t - 1$) an $O(1)$ first-class operation, and resolves package dependencies by **SemVer + Temporal Contracts** together.

---

## Foundational Axioms

| Axiom | Construct | Guarantee |
| :--- | :--- | :--- |
| **Time as a Dimension** | `state X(t) : Type = expr` | Every `(timeline_id, t)` state coordinate is immutable; nothing is silently overwritten. |
| **Constraints as Structure** | `constraint Name { forall t: P }` | Invariants are declared separately from control flow and enforced across all timelines. |
| **Branching Timelines** | `branch op(...) { commit ~> ... revert ~> ... }` | Execution forks into candidate trajectories; invalid branches are pruned at the exact violating tick $t$. |
| **Reversible Computation** | `~>` transitions | State transitions are invertible relations; stepping backward ($t \to t - 1$) is $O(1)$. |
| **Deterministic Replay** | BLAKE3 Merkle trees + canonical IEEE-754 | Identical `.vyl` inputs yield identical branch IDs, pruning ticks, and state hashes across Linux and Windows. |
| **Accessible by Construction** | WCAG 2.1 AA geometric markers | Every CLI, TUI, and Webview pairs colour with `●` Verified, `▲` Branched/Warning, and `✕` Violated/Pruned. |

<div align="center">
  <br>
  <img alt="Veyll Temporal Execution Model" src="../assets/temporal-execution-diagram.svg" width="760">
</div>

---

## The Veyll Ecosystem

### Core Repositories (`v1.0.0` GA — 18-Month LTS)

| Repository | Role & Capabilities | Accent |
| :--- | :--- | :--- |
| [`veyll-lang/veyll`](https://github.com/veyll-lang/veyll) | Core language, `veylc` compiler, parallel SMT/CEGAR solver, `veyl-mir`, bytecode/WASM/C99/AOT codegen, `veyl-lsp`, reversible Merkle runtime, `std/`, and `veyl` CLI. | `#5B6BF8` |
| [`veyll-lang/trace`](https://github.com/veyll-lang/trace) | Temporal debugger & deterministic replay engine (`veyl-trace`, `veyl-trace-dap`) with headless CLI, Ratatui TUI, offline Web Inspector, causality slicing, `--what-if` counterfactuals, and `.vylproof` attestations. | `#E5A93C` |
| [`veyll-lang/loom`](https://github.com/veyll-lang/loom) | Package registry (`loom`, `loom-server`), SemVer + temporal contract solver, canonical `.vylpkg` archives, `loom-tlog` Merkle transparency log, CycloneDX/SPDX SBOMs, and offline web portal. | `#34D399` |
| [`veyll-lang/vscode`](https://github.com/veyll-lang/vscode) | Official Visual Studio Code extension (`veyll-lang.veyll`) for VS Code, Cursor, Windsurf, VSCodium, and Antigravity: LSP intelligence, `stepBack` DAP debugging, 1:2-slope Timeline DAG, and Loom explorer. | `#60A5FA` |
| [`veyll-lang/.github`](https://github.com/veyll-lang/.github) | Organization-wide community health files, issue/PR templates, CI validation workflows, design tokens, and brand assets. | — |

### Planned Companion Repositories

| Repository | Role | Accent |
| :--- | :--- | :--- |
| [`veyll-lang/prism`](https://github.com/veyll-lang/prism) | Dedicated standalone IDE for `.vyl` authoring, constraint matrices, and branching timeline visualization. | `#2CC7D0` |
| [`veyll-lang/spec`](https://github.com/veyll-lang/spec) | Standalone formal specification portal, RFC archive, and verification semantics. | — |
| [`veyll-lang/docs`](https://github.com/veyll-lang/docs) | Official interactive documentation, tutorials, and `.vyl` learning resources. | — |

---

## Supported File Formats

All repositories share a unified set of deterministic file formats and official **Veyll Icons**:

- <img src="../assets/icons/veyll-vyl-icon.svg" width="16" align="absmiddle"> **`.vyl`** — Veyll temporal source module.
- <img src="../assets/icons/veyll-vylspec-icon.svg" width="16" align="absmiddle"> **`.vylspec`** — Formal temporal specification module.
- <img src="../assets/icons/veyll-vyltest-icon.svg" width="16" align="absmiddle"> **`.vyltest`** — Deterministic temporal test suite.
- <img src="../assets/icons/veyll-vylc-icon.svg" width="16" align="absmiddle"> **`.vylc`** — Compiled Veyll bytecode module.
- <img src="../assets/icons/veyll-vyltrace-icon.svg" width="16" align="absmiddle"> **`.vyltrace` / `.vyltrace.zst`** — Portable BLAKE3-verified temporal execution & replay bundle.
- <img src="../assets/icons/veyll-vylidx-icon.svg" width="16" align="absmiddle"> **`.vyltrace.idx`** — Binary $O(\log T)$ checkpoint seek index (`VYLIDX01`).
- <img src="../assets/icons/veyll-vylproof-icon.svg" width="16" align="absmiddle"> **`.vylproof`** — Standalone `MerkleProof` inclusion attestation.
- <img src="../assets/icons/veyll-vylpkg-icon.svg" width="16" align="absmiddle"> **`.vylpkg`** — Canonical zstd-compressed, BLAKE3-addressed Loom package archive.
- <img src="../assets/icons/veyll-manifest-icon.svg" width="16" align="absmiddle"> **`veyl.toml`** — Project and workspace manifest (`edition = "2026"`).
- <img src="../assets/icons/veyll-lock-icon.svg" width="16" align="absmiddle"> **`veyl.lock`** — Deterministic BLAKE3 dependency lockfile shared bit-for-bit by `veyl` and `loom`.
- <img src="../assets/icons/veyll-loomtoml-icon.svg" width="16" align="absmiddle"> **`loom.toml`** — Loom registry, mirror, and credential configuration.
- <img src="../assets/icons/veyll-vylfmt-icon.svg" width="16" align="absmiddle"> **`.vylfmt.toml`** — Lossless formatter configuration.

---

## Quick Start

### Install the Unified Toolchain (`veylup`)

Installs **Veyll** (`veyl`, `veylc`, `std/`), **Trace** (`veyl-trace`, `veyl-trace-dap`), and optionally **Loom** (`loom`, `loom-server`):

**Linux / macOS:**
```sh
curl -fsSL https://raw.githubusercontent.com/veyll-lang/veyll/main/scripts/veylup.sh | sh
```

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/veyll-lang/veyll/main/scripts/veylup.ps1 | iex
```

**Visual Studio Code / Open VSX:**
```sh
code --install-extension veyll-lang.veyll
```

### End-to-End Temporal Workflow

```vyl
state Balance(t) : Int = 1_000

constraint NonNeg {
  forall t: Balance(t) >= 0
}

branch settle(amount: Int) {
  commit ~> Balance(t + 1) = Balance(t) - amount
  revert ~> Balance(t + 1) = Balance(t)
}

fn main() {
  settle(400)
  settle(700)
}
```

```sh
# 1. Verify temporal constraints across all branching timelines
veyl check --timeline=all examples/ledger.vyl

# 2. Execute valid trajectories and emit a portable .vyltrace bundle
veyl run --save-trace out.vyltrace examples/ledger.vyl

# 3. Verify BLAKE3 Merkle integrity and inspect timelines in Trace
veyl-trace verify --strict out.vyltrace
veyl-trace inspect --tick 2 out.vyltrace

# 4. Verify dependency contracts and lockfile determinism with Loom
loom check
loom verify --strict --proofs
```

```text
$ veyl check --timeline=all examples/ledger.vyl

  VEYLL 1.0.0 · temporal constraint verifier

  ├─ timeline #01  [t=0 → t=02]   ● VERIFIED   (NonNeg satisfied)
  ├─ timeline #02  [t=0 → t=02]   ✕ PRUNED     constraint `NonNeg` violated at t=02 (got -100)
  └─ timeline #03  [t=0 → t=02]   ▲ CONVERGED  → state hash 0x9f2a..c41e

  Result: 2 valid trajectories · 1 pruned · deterministic replay ready
```

---

## Cross-Cutting Engineering Standards

- **Strict Determinism:** Core compiler, solver, replay, and resolver crates forbid `HashMap`/`HashSet` in favour of `BTreeMap`/`BTreeSet`, normalize IEEE-754 floats (`-0.0 → +0.0`, canonical quiet NaN), and verify identical BLAKE3 Merkle roots across Linux and Windows in CI.
- **Memory Safety:** Core runtime, debugger, DAP, and package crates enforce `#![forbid(unsafe_code)]`.
- **Mechanized Soundness:** Core reversibility, constraint-pruning soundness, replay determinism, and type preservation are formalized in Lean 4 and Coq in [`veyll-lang/veyll`](https://github.com/veyll-lang/veyll/tree/main/spec/proofs).
- **Offline-First & Zero-CDN:** Every web inspector, registry portal, and VS Code Webview operates offline with strict Content Security Policies and zero external CDN fetches.
- **Accessibility (WCAG 2.1 AA):** Status is never conveyed by colour alone—every diagnostic, TUI, and Webview pairs colour with geometric markers (`●`, `▲`, `✕`).

---

## Community & Governance

- **Discussions:** [GitHub Discussions](https://github.com/orgs/veyll-lang/discussions)
- **Contributing & RFCs:** [CONTRIBUTING.md](../CONTRIBUTING.md)
- **Governance & Releases:** [GOVERNANCE.md](../GOVERNANCE.md)
- **Security Policy:** [SECURITY.md](../SECURITY.md) (`security@veyll.org`)
- **Code of Conduct:** [CODE_OF_CONDUCT.md](../CODE_OF_CONDUCT.md)
- **Support Channels:** [SUPPORT.md](../SUPPORT.md)

---

## License

Dual-licensed under [MIT](../LICENSE-MIT) or [Apache-2.0](../LICENSE-APACHE), at your option.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../assets/footer-dark.svg" />
    <source media="(prefers-color-scheme: light)" srcset="../assets/footer-light.svg" />
    <img alt="Veyll — Beyond linear execution." src="../assets/footer-dark.svg" width="100%" />
  </picture>
</p>
