# Git Workflow & Versioning Reference

Detailed examples, templates, commands, and rationalizations for `git-workflow-and-versioning`.

## Trunk-Based Development & Worktrees

```
main ──●──●──●──●──●──●──●──●──●──  (always deployable)
        ╲      ╱  ╲    ╱
         ●──●─╱    ●──╱    ← short-lived feature branches (1-3 days)
```

### Branch Naming

```
feature/<short-description>   → feature/task-creation
fix/<short-description>       → fix/duplicate-tasks
chore/<short-description>     → chore/update-deps
refactor/<short-description>  → refactor/auth-module
```

### Parallel Work with Worktrees

```bash
# Create worktrees for parallel feature branches
git worktree add ../project-feature-a feature/task-creation
git worktree add ../project-feature-b feature/user-settings

# Clean up after merge
git worktree remove ../project-feature-a
```

## Commit Discipline & Save Points

### Work & Save Point Pattern

```
Implement slice → Test → Verify → Commit → Next slice
```

If an experiment fails and you need to discard uncommitted work, ask the user before running `git reset --hard HEAD`.

### Atomic Commits & Message Format

```
# Good: Self-contained commits
a1b2c3d Add task creation endpoint with validation
d4e5f6g Add task creation form component

# Bad: Mixed concerns
x1y2z3a Add task feature, fix sidebar, update deps, refactor utils
```

```
<type>: <short description>

<optional body explaining why, not what>
```

Example:
```
feat: add email validation to registration endpoint

Prevents invalid email formats from reaching the database.
Uses Zod schema validation at the route handler level,
consistent with existing validation patterns in auth.ts.
```

### Size Guidelines

- `~100 lines` — Easy to review, easy to revert
- `~300 lines` — Acceptable for a single logical change
- `~1000 lines` — Split into smaller changes

## Change Summary Template

```
CHANGES MADE:
- src/routes/tasks.ts: Added validation middleware to POST endpoint
- src/lib/validation.ts: Added TaskCreateSchema using Zod

THINGS I DIDN'T TOUCH (intentionally):
- src/routes/auth.ts: Has similar validation gap but out of scope
- src/middleware/error.ts: Error format could be improved (separate task)

POTENTIAL CONCERNS:
- The Zod schema is strict — rejects extra fields. Confirm this is desired.
- Added zod as a dependency (72KB gzipped) — already in package.json
```

## Pre-Commit Hygiene & Automation

```bash
git diff --staged
git diff --staged | grep -i "password\|secret\|api_key\|token"
npm test
npm run lint
npx tsc --noEmit
```

Automate with `lint-staged` + `husky` in `package.json`:

```json
{
  "lint-staged": {
    "*.{ts,tsx}": ["eslint --fix", "prettier --write"],
    "*.{json,md}": ["prettier --write"]
  }
}
```

## Git Debugging Commands

```bash
# Find which commit introduced a bug
git bisect start
git bisect bad HEAD
git bisect good <known-good-commit>

# View recent changes or search history
git log --oneline -20
git diff HEAD~5..HEAD -- src/
git log --grep="validation" --oneline

# Find who last changed a specific line
git blame src/services/task.ts
```

## Release, Tagging & Changelog

### Tagging

```bash
git tag -a v1.4.0 -m "Release 1.4.0"
git push origin v1.4.0   # pushing is done by the user, or by the agent only on explicit instruction
```

### Changelog Format

```markdown
## [1.4.0] - 2025-06-12
### Added
- Bulk task import via CSV
### Fixed
- Timezone drift in recurring task due dates
### Deprecated
- `GET /v1/tasks/all` — use the paginated `GET /v1/tasks` (removal in 2.0)
```

## Common Rationalizations

| Rationalization | Reality |
|---|---|
| "I'll commit when the feature is done" | One giant commit is impossible to review, debug, or revert. Commit each slice. |
| "The message doesn't matter" | Messages are documentation for future humans and agents. |
| "I'll squash it all later" | Squashing destroys the development narrative. Prefer clean incremental commits. |
| "Branches add overhead" | Short-lived branches are free and prevent collisions. Merge within 1–3 days. |
| "I'll split this change later" | Large changes are harder to review, riskier to deploy, and harder to revert. |
| "I don't need a .gitignore" | Until `.env` with production secrets gets committed. Set it up immediately. |
| "It's just a small fix, bump the patch" | Check what consumers observe. A behavior change they relied on is a major. |
| "The changelog is just the commit log" | Commits are for you; the changelog is curated by user impact. |
| "We'll write the changelog at release time" | Impact gets reconstructed from memory and half is missing. Write with the change. |
