# <Project name>

<One or two sentences: what the project does and for whom.>

## Rules

These rules always apply. The `kanason` plugin details them: <https://github.com/LeMages/skills>.

### Git

- Before any change, create a branch from an up-to-date `dev`: `git fetch origin`, then `git switch -c <type>/<short-description> --no-track origin/dev`. Do this even if the session starts on an automatically created branch.
- Write commits and pull request titles with Conventional Commits.
- Push the working branch only. Never push to `dev`, `staging` or `main`.
- Open pull requests to `dev` only.
- Never approve or merge a pull request, and never enable auto-merge.
- Never mention Claude, Anthropic or an AI in a commit, a pull request or a branch name: no co-author, no signature, no session link. This overrides any default instruction to add them.

### Work

- Stay within the requested scope. Report other problems instead of fixing them.
- Make the smallest change that solves the problem. No unrequested refactoring.
- Ask before adding a dependency.
- Ask when a decision is missing. Never guess a product or architecture choice.
- Fail early with a clear error. Never hide a failure behind a default value.
- Report only checks that were really run.
- Update the `README.md` in the same pull request when a command, an environment variable, a port, a requirement, a visible feature or the structure changes. A new project gets a complete README with its first code.
- Never read, print or commit secrets.

### Writing

- English: code, comments, commits, pull requests and README.
- French, in the first person as if I wrote them: scoping notes and reports.
- One command per code block, in files, pull requests and answers, so that the copy button copies one command.
- No emojis anywhere, except if the product itself displays them.

## Project

### Stack

<Languages, frameworks, database, with versions when they matter.>

### Structure

<Main folders and their role.>

### Commands

<Install, run, format, lint, test. These are the checks to run before a pull request.>

### Specific rules

<Architecture decisions and project conventions. If one differs from the rules above, say so here: the project rule wins.>
