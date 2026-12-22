# Pull Request Checklist

## Description
<!-- Clear, concise description of the change. Link related issues/RFCs. -->

## Component(s) Affected
- [ ] veyll/veylc (core language, compiler, solver, runtime, stdlib, CLI)
- [ ] prism (IDE for .vyl, constraints, branching timelines)
- [ ] loom (package registry, constraint module manager)
- [ ] trace (temporal debugger, deterministic replay)
- [ ] spec (formal specification, verification semantics)
- [ ] docs (documentation, guides, learning resources)
- [ ] vscode (VS Code extension)
- [ ] .github (org-wide files, templates, workflows)

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update
- [ ] Refactoring / Internal improvement
- [ ] Performance optimization
- [ ] Test infrastructure

## Testing
- [ ] All existing tests pass (`cargo test` / `npm test` / `pytest`)
- [ ] New tests added for the change
- [ ] **Deterministic replay check**: `trace replay` produces identical timeline hashes
- [ ] **Constraint solver verification**: New/changed constraints verified with `veylc --verify`
- [ ] Manual testing performed (describe below)

### Manual Testing Notes
<!-- Describe manual testing steps and results -->

## Specification Alignment
- [ ] No spec changes required
- [ ] Spec updated in `veyll-lang/spec` (link PR: )
- [ ] RFC referenced (link: )

## Documentation
- [ ] No docs changes required
- [ ] Docs updated in `veyll-lang/docs` (link PR: )
- [ ] Inline code comments updated
- [ ] CLI help text updated (`veylc --help`, `veyl --help`)

## Temporal Semantics Impact
<!-- Required for veyll/veylc, trace, and spec changes -->
- [ ] **Branching timelines**: No unintended branch creation/merging/pruning
- [ ] **Constraint solving**: Solver soundness/completeness preserved
- [ ] **Reversible execution**: State transitions remain reversible
- [ ] **Deterministic replay**: Timeline hashes stable across runs
- [ ] **Verification**: New verification conditions documented

## Migration & Compatibility
- [ ] No breaking changes
- [ ] Breaking changes documented with migration guide
- [ ] Deprecation warnings added (if applicable)
- [ ] Version bump follows semver (patch/minor/major)

## Code Quality
- [ ] Code follows project style (rustfmt / prettier / black)
- [ ] No new compiler warnings
- [ ] No `unwrap()`/`expect()` on fallible operations in production paths
- [ ] Error messages are actionable and include source spans
- [ ] Structured logging added for new code paths (`tracing` crate / `slog`)

## Security
- [ ] No new dependencies without review
- [ ] No secrets, tokens, or credentials in code
- [ ] Input validation on all external boundaries
- [ ] No arbitrary code execution vectors introduced

## Reviewer Notes
<!-- Any specific areas you want reviewers to focus on -->