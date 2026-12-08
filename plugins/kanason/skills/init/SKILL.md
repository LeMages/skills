---
name: init
description: Set up my rules in a project by adding its CLAUDE.md, Claude Code settings and contribution notice.
disable-model-invocation: true
---

# Set up a project

Add three things to the current repository, and nothing else:

| File | Template |
|---|---|
| `CLAUDE.md` | [templates/CLAUDE.md](templates/CLAUDE.md) |
| `.claude/settings.json` | [templates/settings.json](templates/settings.json) |
| Contribution notice in `README.md` | [templates/contributing.md](templates/contributing.md) |

## 1. Check the repository

1. Confirm that the folder is a Git repository with an `origin` remote and an `origin/dev` branch. If one is missing, stop, say what is missing and give me the commands to run. Never push `dev` yourself.
2. Create the branch `chore/project-rules` with the `commit` skill.
3. Read the existing `CLAUDE.md`, `.claude/`, `README.md`, scoping note, manifests and CI files.

## 2. Prepare the content

**`CLAUDE.md`**
- Copy the `Rules` part of the template unchanged.
- Fill the `Project` part from the files you read. Never invent a command, a tool or a decision.
- Ask me, in one message, for what the files do not say. Remove a section that has no content yet.
- Keep the file under 150 lines. Link to the scoping note instead of copying it.

**`.claude/settings.json`**
- If the file exists, merge the template into it: keep every existing key, set `attribution`, and add the missing `deny` entries.

**`README.md`**
- Add the notice as a `Contributing` section, or add its sentence to the existing one.
- If there is no README, create one with the project name, one sentence of description and the notice.

## 3. Ask before changing an existing file

For each file that already exists, show me the differences and wait for my agreement. Point out every existing rule that contradicts the template, and ask which one to keep. Never delete a project rule silently.

New files do not need an agreement.

## 4. Finish

1. Check that `.claude/settings.json` is valid JSON and that `git check-ignore CLAUDE.md .claude/settings.json` prints nothing.
2. Commit with the `commit` skill, then open the pull request with the `pull-request` skill.
3. Remind me that the settings apply to new sessions only, and that `dev`, `staging` and `main` must also be protected on GitHub. Link to <https://github.com/LeMages/skills/blob/main/.github/rulesets/protected-branches.json>.
4. Give me the next step: `/kanason:release` if the project has no version system, otherwise `/kanason:livrer-phase 1`. If it has no scoping note, offer to scope it with me first.
