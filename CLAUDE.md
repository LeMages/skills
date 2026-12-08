# LeMages/skills

Claude Code plugin marketplace that holds my working rules. The scope, decisions and phases are in `docs/cadrage.md`. Read it before starting a phase, and stay within that phase.

## Git

- Always start from an up-to-date `dev`: run `git fetch origin`, then `git switch -c <type>/<short-description> --no-track origin/dev`.
- If the session starts on another branch, such as an automatically created one, switch to a new branch that follows this rule before changing anything.
- Use Conventional Commits types for branch names and commits: `feat`, `fix`, `perf`, `refactor`, `docs`, `test`, `build`, `ci`, `chore`.
- Commit and push on the working branch only. Never push to `dev`, `staging` or `main`.
- Open pull requests to `dev` only.
- Never approve or merge a pull request, and never enable auto-merge.
- Never mention Claude, Anthropic or an AI author in a commit, a pull request or a branch name. No co-author line, no signature, no session link. Naming Claude Code as the product this plugin targets is allowed in file contents only.
- Never use emojis, in Git or in any file.

## Language

- English: skills, code, comments, commits, pull requests, README.
- French, in the first person: scoping notes and reports in `docs/`.
- One command per code block, in files, pull requests and answers.

## Repository rules

- This repository is public. Never add confidential information, personal data, or details from my other projects.
- One skill covers one topic, in `plugins/kanason/skills/<name>/SKILL.md`. A rule is detailed in one skill only.
- Write imperative, verifiable instructions. Remove any rule that cannot be checked.
- Update the skill table of the `README.md` when a skill is added or changes its role.
- Do not add a `version` field to `plugin.json` or `marketplace.json`: it would block updates until changed.

## Check before opening a pull request

```
claude plugin validate .
```

```
claude plugin validate plugins/kanason
```
