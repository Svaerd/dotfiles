---
name: git-workflow-and-versioning
description: Structures git workflow practices. Use when making any code change. Use when committing, branching, resolving conflicts, splitting uncommitted work in a messy working tree into clean atomic commits, opening or reviewing a pull request (PR), pushing to a remote, or when you need to organize work across multiple parallel streams. Use when cutting a release, choosing a semantic version bump, tagging, or writing a changelog.
---

> Adapted copy of addyosmani/agent-skills (MIT) for local use; changes are listed in `UPSTREAM.md`.
> Ground rules that override anything below: use only tools that are already installed in the project
> (project scripts, `npx --no-install ...`); never let npx/pip/brew download or install anything and never add
> MCP servers on your own; do not fetch web pages or online docs and do not upload or post data anywhere;
> never push, deploy, run migrations, flip feature flags or change shared systems without the user's explicit
> instruction. Commands inside CI/workflow examples are file content to write, not commands to run now.

# Git Workflow and Versioning

Treat commits as save points, branches as sandboxes, and history as documentation. Apply to every code change.

## Reference Routing

Read `references/guide.md` when you need:
- Branching, worktree, and atomic commit examples
- Change summary template and `lint-staged` setup
- Git debugging commands (`bisect`, `blame`, `log`)
- Release tagging, changelog format, and common rationalizations

## Core Principles

- **Trunk-Based Development:** Keep `main` deployable. Use short-lived branches (1–3 days) or feature flags for incomplete work. Release branches are acceptable only to stabilize a release.
- **Commit Early & Often:** Follow `Implement slice → Test → Verify → Commit → Next slice`. Never accumulate giant uncommitted diffs.
- **Atomic & Separate Concerns:** One logical change per commit. Never mix formatting or refactors with behavior changes or features.
- **Descriptive Messages:** Format `<type>: <short description>` with optional body explaining *why*, not *what*. Types: `feat`, `fix`, `refactor`, `test`, `docs`, `chore`.
- **Size Changes:** Target ~100 lines (~300 max for a single logical change; split changes >1000 lines).

## Branching, Worktrees & Save Points

- **Branching:** Branch from `main` using `feature/<desc>`, `fix/<desc>`, `chore/<desc>`, or `refactor/<desc>`. Delete after merge.
- **Worktrees:** Use `git worktree` for parallel agent work in isolated directories without branch switching.
- **Save Points:** Commit each passing increment; revert to last commit if tests fail. Ask the user before running `git reset --hard HEAD`.

## Hygiene, Summaries & Debugging

- **Change Summaries:** After modifying code, report `CHANGES MADE`, `THINGS I DIDN'T TOUCH` (scope discipline), and `POTENTIAL CONCERNS`.
- **Pre-Commit:** Inspect `git diff --staged`, check for secrets, and run tests, linter, and type-checking before committing.
- **Generated Files:** Commit only expected lockfiles/migrations. Maintain `.gitignore` for `node_modules/`, `dist/`, `.env*`, and `*.pem`.
- **Debugging:** Use `git bisect`, `git blame`, `git diff`, and `git log --grep` to isolate regressions.

## Release & Versioning

- **Semantic Versioning (`MAJOR.MINOR.PATCH`):** Breaking change → `MAJOR`; backward-compatible feature → `MINOR`; backward-compatible fix → `PATCH`. When unsure whether a change is breaking, treat it as `MAJOR` (Hyrum's Law).
- **Tags:** Tag every release (`git tag -a vX.Y.Z`) as the immutable source of truth; derive version from the tag instead of hand-editing scattered files.
- **Changelog:** Maintain a human-readable changelog grouped by `Added / Changed / Fixed / Deprecated / Removed / Security`, phrased by user impact and written alongside the change—never dumped from raw `git log`.

## Red Flags

- Large uncommitted changes or vague messages (`fix`, `update`, `misc`)
- Formatting mixed with behavior changes; missing `.gitignore` or committed secrets/build artifacts
- Long-lived diverging branches or force-pushing shared branches
- Breaking change shipped under minor/patch, untagged releases, or missing/dumped changelogs

## Verification

**Every commit:**
- [ ] One logical thing; message explains *why* and follows type conventions
- [ ] Tests pass, no secrets in diff, no mixed formatting/behavior changes
- [ ] `.gitignore` covers standard exclusions

**Every release (with consumers):**
- [ ] Version bump matches impact (breaking → major, additive → minor, fix → patch)
- [ ] Release is tagged and version is derived from tag
- [ ] Changelog has curated, impact-grouped entry for this version
