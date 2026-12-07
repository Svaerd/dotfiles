# Git Commit Conventions

Follow these rules whenever creating git commits in any project.

## Commit Message Format

Use `type(scope): subject` in English:

- **Example:** `feat(tugas-2): add dependency`
- **Allowed `type`:** `feat`, `fix`, `chore`, `docs`, `refactor`, `test`, `build`, `ci`, `perf`, `style`
- **`scope`:** Required, lowercase `kebab-case` identifying the task, module, or area (e.g., `tugas-2`, `db`, `auth`, `repo`).
- **`subject`:** Imperative mood, lowercase first letter, no trailing period, and keep the full header line at most 72 characters.
- **Body (optional):** Add a short body explaining *why* when intent is not obvious from the diff.

## Atomic Commits

- **One logical change per commit:** Separate distinct concerns (e.g., database setup in one commit, API endpoint in another, unrelated cleanup in another).
- **Keep every commit self-contained:** Never commit half-broken code that breaks the build.
- **Selective staging:** Stage only files belonging to the current commit (`git add <file>` or `git add -p`). Never run `git add .` or `git add -A` when unrelated changes exist in the working tree.

## Pre-Commit Safety Checks

- Inspect `git status` and `git diff --staged` before committing so `.env`, secrets, build artifacts, and unrelated edits stay out.
- Never run `git commit --amend`, `git rebase`, or `git push --force` unless explicitly asked.
