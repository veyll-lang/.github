# Security Policy

## Supported Versions

The following `1.0.x` LTS releases are currently supported with security updates:

| Component | Version | Status | Support Window |
| :--- | :--- | :--- | :--- |
| `veyll-lang/veyll` | `1.0.x` | Supported (LTS) | `2026-12-26` – `2028-06-26` |
| `veyll-lang/trace` | `1.0.x` | Supported (LTS) | `2026-12-26` – `2028-06-26` |
| `veyll-lang/loom` | `1.0.x` | Supported (LTS) | `2026-12-26` – `2028-06-26` |
| `veyll-lang/vscode` | `1.0.x` | Supported (LTS) | `2026-12-26` – `2028-06-26` |
| Pre-release | `< 1.0.0` | Unsupported | Upgrade to `1.0.0` |

## Reporting a Vulnerability

**Do not file public issues for security vulnerabilities.**

Report vulnerabilities privately via email to **security@veyll.org**.

Include the following information:

- Description of the vulnerability
- Steps to reproduce (minimal `.vyl` code if applicable)
- Affected component(s): veyll/veylc, prism, loom, trace, spec, docs, vscode
- Affected version(s)
- Potential impact assessment
- Any known mitigations or workarounds

### Response SLA

| Severity | Acknowledgment | Assessment | Fix Target |
|----------|----------------|------------|------------|
| Critical (RCE, arbitrary code execution) | 24 hours | 72 hours | 7 days |
| High (privilege escalation, data exposure) | 48 hours | 7 days | 14 days |
| Medium (DoS, logic bypass) | 72 hours | 14 days | 30 days |
| Low (information disclosure, minor) | 7 days | 30 days | Next release |

We will:
1. Acknowledge receipt within the SLA
2. Assess the vulnerability and determine severity
3. Develop and test a fix
4. Coordinate disclosure timeline with reporter
5. Release patched version(s)
6. Publish security advisory

## Disclosure Policy

- We follow **coordinated vulnerability disclosure**
- We request 90 days before public disclosure
- We credit reporters in security advisories (unless anonymity requested)
- We do not offer a bug bounty program at this time

## Scope

### In Scope

- `veylc` compiler (code execution via malicious `.vyl`, constraint solver exploits)
- `veyl` CLI (argument injection, path traversal)
- Runtime (memory safety, deterministic replay integrity)
- `trace` replay engine (hash collision, state corruption)
- `loom` registry (package verification bypass, supply chain)
- `prism` IDE (LSP injection, XSS in timeline visualization)
- `vscode` extension (arbitrary code execution, workspace trust)

### Out of Scope

- User-written `.vyl` programs (language semantics are not a security boundary)
- Third-party packages from Loom (ecosystem packages are not vetted)
- Denial of service via resource exhaustion (compilation complexity is unbounded by design)
- Social engineering, phishing, or physical attacks

## Security Best Practices for Contributors

### Dependencies

- All dependencies audited via `cargo audit` / `npm audit` / `pip-audit`
- Minimum version pinning in `Cargo.toml` / `package.json` / `pyproject.toml`
- No `build.rs` executing arbitrary code
- No `proc-macro` crates without review

### Compiler & Runtime

- All parser inputs validated; no unbounded recursion
- Constraint solver: complexity bounds enforced; no solver-induced hangs
- Replay engine: state hashes cryptographically verified (BLAKE3 with canonical IEEE-754 float normalization)
- No `unsafe` without formal justification and review
- FFI boundaries: explicit validation, no implicit trust

### CLI & Tools

- Argument parsing: structured, no shell interpolation
- File operations: path canonicalization, symlink resolution
- Network: TLS 1.2+ only; certificate validation enforced
- Subprocess: explicit allowlist; no user input in command construction

### Web (Prism, Loom UI)

- Content Security Policy: strict; no inline scripts
- Input sanitization: all user content escaped
- Authentication: JWT with short expiry; refresh token rotation
- CORS: restrictive origins only

## Contact

Security team: **security@veyll.org**

PGP Key (for sensitive reports):
```
-----BEGIN PGP PUBLIC KEY BLOCK-----
[Key available at https://veyll.org/security.asc]
-----END PGP PUBLIC KEY BLOCK-----
```

## Acknowledgments

We thank the following researchers for responsible disclosure:

- [Hall of Fame](https://veyll.org/security/hall-of-fame)