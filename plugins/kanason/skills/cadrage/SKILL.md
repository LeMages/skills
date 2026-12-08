---
name: cadrage
description: Scope a project with me, then write its scoping note (note de cadrage) with testable phases. Use when I want to define a new project, start from an idea, or write or update a scoping note, in a conversation or in a repository.
---

# Scope a project

The result is the file `cadrage.md`, placed in `docs/` of the project. The repository often does not exist yet: the discussion and the note do not need it. Do not write any application code.

## 1. Discuss first

1. Read what exists, if anything: repository, README, documents, wireframe.
2. Ask the questions that change the project, grouped and few. Give your recommendation for each one, with its reason.
3. Say clearly when one of my ideas looks bad, and propose a better one.
4. Check versions, limits and prices of the proposed tools in their current documentation.
5. Present the decisions and the list of phases in tables, and wait for my agreement.

Write no file before this agreement.

If `docs/cadrage.md` already exists, do not rewrite it. Ask whether I want an update, as defined below, or a note for a new subject in another file.

## 2. Write the note

Use [templates/cadrage.md](templates/cadrage.md). Write in French, in the first person as if I wrote it.

- Write each decision with its reason.
- One phase is one pull request that I can review, and it leaves the project working.
- Phase 1 sets the foundation: structure, checks in CI, README. Risky parts come early.
- End each phase with criteria that can be checked: "un e-mail invalide renvoie 400", never "ça marche bien".
- When there is an interface, plan the validation of a `wireframe.html` before the phase that builds it.
- When something is deployed, use the branches `dev`, `staging` and `main`. Otherwise, use `dev` and `main`.
- Give no date, unless I gave one.

## 3. Rules of the note

Once merged, only two sections change:

- `Avancement`, filled by the `livrer-phase` skill.
- `Mises à jour`: one entry for each technical decision that I agreed to change. The original text stays as it is, and the update wins over it.

Never change the goal or the criteria of a phase.

## 4. Finish

**The repository exists**: commit with the `commit` skill and open the pull request with the `pull-request` skill.

**The repository does not exist yet**: never create it yourself. Give me:

1. The file `cadrage.md`, to put in `docs/`, and [templates/protected-branches.json](templates/protected-branches.json), to put in `.github/rulesets/`. Send them as files when the session allows it.
2. The commands below, filled with the real names, one per code block, with one sentence on what each one does. I run them in the folder of the project.

| Order | Command |
|---|---|
| 1 | `git init -b main` |
| 2 | `git add docs/cadrage.md .github/rulesets/protected-branches.json` |
| 3 | `git commit -m "docs: add the scoping note"` |
| 4 | `gh repo create <owner>/<repository> --private --source . --push`, or `--public` |
| 5 | `git push origin main:staging`, only when something is deployed |
| 6 | `git switch -c dev` |
| 7 | `git push -u origin dev` |
| 8 | `gh api --method POST repos/<owner>/<repository>/rulesets --input .github/rulesets/protected-branches.json` |

Ask whether the repository is public or private if I did not say it. The last command protects the branches and comes last, because it blocks direct pushes. On a private repository, it requires GitHub Pro: say so.

Then give me the next command: `/kanason:init` if the project has no `CLAUDE.md`, otherwise `/kanason:release` if it has no version system, otherwise `/kanason:livrer-phase 1`.
