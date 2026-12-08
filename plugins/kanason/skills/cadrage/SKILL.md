---
name: cadrage
description: Scope a project with me, then write its scoping note with testable phases.
disable-model-invocation: true
---

# Scope a project

Subject, when given: $ARGUMENTS

The result is `docs/cadrage.md`. Do not write any application code.

## 1. Discuss first

1. Read what exists: repository, README, documents, wireframe.
2. Ask the questions that change the project, grouped and few. Give your recommendation for each one, with its reason.
3. Say clearly when one of my ideas looks bad, and propose a better one.
4. Check versions, limits and prices of the proposed tools in their current documentation.
5. Present the decisions and the list of phases in tables, and wait for my agreement.

Write nothing in the repository before this agreement.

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

Commit with the `commit` skill and open the pull request with the `pull-request` skill. Then give me the next command: `/kanason:release` if the versions are not set up yet, otherwise `/kanason:livrer-phase 1`.
