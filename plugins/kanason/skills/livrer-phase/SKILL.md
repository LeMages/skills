---
name: livrer-phase
description: Deliver one phase of the scoping note, from the branch to the pull request, with a progress table that allows resuming.
disable-model-invocation: true
---

# Deliver a phase

Requested phase: $ARGUMENTS

If no phase is given, read the progress table, propose the next phase, and wait for my answer.

## 1. Prepare

1. Run `git fetch origin`. Read `docs/cadrage.md` on `origin/dev` completely, including `Mises à jour`. An update wins over the original text.
2. Look for an unfinished branch of this phase on `origin` and locally. If there is one, go to "Resume".
3. Check that every step of the previous phases is `OK` on `origin/dev`. If not, the previous phase is not merged: stop and tell me.
4. If an important decision is missing, ask all your questions now, before any code.
5. If the phase is too large for one reviewable pull request, propose a split and wait for my answer.

## 2. Split into steps

1. Create the branch `feat/phase-<N>-<short-description>` with the `commit` skill.
2. Replace the rows of this phase in `Avancement` with its steps, in order. One step is one commit that leaves the project working, with its planned message:

| Phase | Étape | Commit | État |
|---|---|---|---|
| 2 | Table des utilisateurs | `feat(db): add the users table` | À faire |

If the note has no `Avancement` section, add it at the top, with this table.

3. Commit this table first (`docs: plan phase <N>`), and push the branch.

## 3. Do each step

1. Set the state of the step to `En cours`.
2. Write the code, its tests and its documentation, with the skills that apply.
3. Run the checks of the project. Set the state to `OK` only when the step is complete and all the tests pass.
4. Commit the code and the table together, then push at once, so that nothing is lost if the session stops.

Never set `OK` for a step that is not tested, and never weaken or delete a test to make it pass. If a step must be split or added, update the table.

## 4. Limits

- Stay within the phase. Report anything else in the pull request.
- Never change the goal or the criteria of a phase, in the note or in practice. If a criterion cannot be met, stop and tell me.
- For a small choice that the note does not cover, decide, and explain it in the `Notes` of the pull request.
- When a technical choice of the note turns out to be bad, such as an unsuitable library, stop. Do not work around it and do not replace it on your own. Show me:
  - what fails, with the proof: test, error or measurement;
  - the alternatives, with your recommendation;
  - what it changes for the rest of the project.
- If I agree to the change, leave the original text of the note as it is, and add an entry at the end, in `Mises à jour`. Create this section if it is missing:

```markdown
### <date> : <sujet> (phase <N>)

- **Décision d'origine** : <...>
- **Problème constaté** : <..., avec la preuve>
- **Nouvelle décision** : <...>
```

## 5. Finish

1. Check each criterion of the phase one by one, by running it. Write each one with its proof in the `Checks` of the pull request.
2. Open the pull request with the `pull-request` skill.
3. Stop there. Never start the next phase without my request.

After my review or a CI failure, fix on the same branch and in the same pull request.

## Resume

1. Switch to the existing branch of the phase and pull it. Do not create another one.
2. If there are uncommitted changes, show them to me before doing anything.
3. Compare the progress table with `git log origin/dev..HEAD`, and run all the tests. If a step marked `OK` fails, set it back to `En cours` and fix it first.
4. Tell me in one sentence where the work resumes, then continue with the first step that is not `OK`.
