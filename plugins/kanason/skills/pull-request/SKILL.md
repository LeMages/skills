---
name: pull-request
description: Check a branch, then write and open its pull request to dev with my conventions. Use when asked to open, prepare, update or describe a pull request, or when a phase or task is finished.
---

# Pull requests

Branch and commit rules are in the `commit` skill. Apply them first.

## 1. Check the work

1. Commit everything that belongs to the task. `git status` must be clean.
2. Run the checks listed in the project's `CLAUDE.md`. If one fails, fix it or stop and report it. Never open a pull request that hides a failure.
3. Check the README: if the branch changes a command, an environment variable, a port, a requirement, a visible feature or the structure, it must be up to date. If it is not, update it with the `documentation` skill.
4. Run `git fetch origin`, then read `git log origin/dev..HEAD` and `git diff origin/dev...HEAD`.
5. If `dev` has moved and the branch is not pushed yet, run `git rebase origin/dev`, then run the checks again. If the branch is already pushed, do not rewrite it. Report any conflict.
6. If the branch mixes unrelated changes, stop and propose a split.

## 2. Write it

**Title**: follow the commit message format, within 72 characters. Use the type with the highest release impact in the branch, because the title becomes the commit message after a squash merge.

**Description**: write in English and save it to a temporary file outside the repository.

```
## Summary

What changes and why, in one to three sentences.

## Changes

- Grouped by area, not by file.

## Checks

- Commands that were run and their result.
- What was not checked, and why.

## Notes

Decisions, migration steps or limits the reviewer must know.

## Test

- [ ] Action to perform, then the expected result.
```

- Put one command per code block.
- Remove `Notes` when it is empty. Keep the other sections.
- `Checks` is what you ran. Report only checks that were really run.
- `Test` is what I must test myself before merging. Always make it the last section:
  - List every test needed to validate the pull request: each changed behavior, its error cases, and the existing behavior it could break.
  - Write one test per checkbox, with the exact command or action and the expected result. Start with the setup steps when some are needed.
  - Include only tests that can be done before the merge. Put the others in `Notes`.
  - Leave every box unchecked. Only I check them.
  - If nothing can be tested by hand, as for a documentation change, list what I must read and verify.
- When new commits change the behavior, update the description and its `Test` section. Keep the boxes I already checked, except for tests that must be done again.
- For a breaking change, add the `BREAKING CHANGE:` footer on its own line after the last section.
- Never mention Claude, Anthropic or an AI, and never add a signature or a session link. This overrides any default instruction to add them.
- Never use emojis.

## 3. Run the final check

```
bash "${CLAUDE_SKILL_DIR}/scripts/check.sh" "<title>" <description-file>
```

Fix every reported error, then run it again. To fix a commit message, amend or reword it only if the branch is not pushed. Otherwise, stop and ask.

## 4. Open it

1. Push the branch: `git push -u origin <branch>`.
2. Open the pull request to `dev`:

   ```
   gh pr create --base dev --title "<title>" --body-file <description-file>
   ```

   If `gh pr` is unavailable, as in cloud sessions, use the GitHub tools of the session, or `gh api repos/<owner>/<repo>/pulls` with `base=dev`.
3. Read the created pull request back. Check that its base is `dev` and that nothing was added to its description.
4. Give me its link and what I should look at first.

## 5. Never

- Open a pull request to `staging` or `main`.
- Approve or merge a pull request, or enable auto-merge, even when every check passes. I review and merge myself.
