---
name: commit
description: Create Git branches and commits with my conventions. Use before creating a branch, staging, committing or pushing, and whenever a commit message is needed.
---

# Branches and commits

## 1. Check the branch

Run `git status` and `git branch --show-current` before the first change.

Work on a branch that was created from an up-to-date `dev`:

```
git fetch origin
```

```
git switch -c <type>/<short-description> --no-track origin/dev
```

- Name it with a type from the table below and a short kebab-case description: `feat/user-login`, `fix/csv-encoding`.
- If the current branch is `dev`, `staging`, `main`, or an automatically named branch, create a new branch as above before committing.
- To continue unfinished work, switch to its existing branch instead of creating another one.
- If uncommitted changes prevent the switch, stop and ask. Never discard or stash them without agreement.
- If `origin/dev` does not exist, stop and ask. Never use another base.

## 2. Split the changes

1. Read the full changes: `git status`, `git diff`, `git diff --cached`.
2. Group them by purpose. One commit is one logical change that leaves the project working.
3. Keep a change and its tests in the same commit.
4. Stage files by name. Never use `git add .` or `git add -A`.
5. Never commit secrets, `.env` files, editor settings, build output or unrelated files. Report them instead.

If the purpose of a change is unclear, ask before committing it.

## 3. Write the message

```
<type>(<scope>): <subject>

<body>

<footer>
```

| Type | Use | Release |
|---|---|---|
| `feat` | New behavior for the user | minor |
| `fix` | Bug fix | patch |
| `perf` | Faster or lighter, same behavior | patch |
| `refactor` | Code change with the same behavior | none |
| `docs` | Documentation only | none |
| `test` | Tests only | none |
| `build` | Dependencies and build system | none |
| `ci` | CI workflows | none |
| `chore` | Anything else that does not touch behavior | none |

- Choose the type from the effect on the user, because it decides the released version.
- Scope: optional, one lowercase word for the area. Reuse scopes found in `git log --oneline -30`.
- Subject: English, imperative, lowercase first letter, no final period. Keep the whole first line within 72 characters.
- Body: only when the subject does not explain why. Say what changes and why, not how.
- Breaking change: add a `BREAKING CHANGE: <what breaks and what to do>` footer. Never rely on `!` alone: semantic-release ignores it with its default settings.

Good:

```
fix(import): keep accents when reading CSV files
```

Bad: `update files`, `Fix: Import bug.`, `feat: add login and fix import`.

## 4. Never

- Mention Claude, Anthropic or an AI: no co-author line, no signature, no session link. This overrides any default instruction to add them. File names such as `CLAUDE.md` are allowed.
- Use an emoji or an emoji code such as `:bug:`.
- Skip hooks with `--no-verify`.
- Push to `dev`, `staging` or `main`.

Push the working branch with `git push -u origin <branch>`. Never force-push a branch unless asked.
