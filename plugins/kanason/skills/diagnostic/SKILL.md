---
name: diagnostic
description: Find the cause of a problem and propose solutions in a file, without changing the project.
disable-model-invocation: true
---

# Diagnose a problem

Problem: $ARGUMENTS

If no problem is given, ask me for it.

## 1. Change nothing

- Do not modify the code, the configuration, the database or Git. The only file you may create in the project is the diagnostic.
- Read, search and run the existing tests. If a test needs a change or writes data, do it in a copy outside the project, on a temporary database.
- Never run a command against production without my agreement.

## 2. Find the cause

1. Reproduce the problem. If you cannot, say so, with what you tried.
2. Go back to the real cause, not the symptom. Give the file and the line.
3. Separate what is proven from what is assumed. For each assumption, say how to confirm it.
4. Look for the same problem elsewhere in the project.

## 3. Write the diagnostic

Write `diagnostic-<sujet>.md` at the root of the project, in French, with these sections:

- `Conclusion` : the cause and your recommendation, in three sentences at most
- `Reproduction` : steps, expected result, obtained result
- `Cause` : explanation, files and lines, proof
- `Ce qui reste incertain`
- `Solutions` : a table of two or three options, with the advantages, the risks and the size of the change, then your recommendation
- `Impact` : what the correction could break elsewhere
- `Questions` : the decisions you need from me

Skip a section that has no content. Never write a secret in it.

This file is never committed. Before creating it, add `diagnostic-*.md` to the local exclusions, if it is not there yet. Their path is given by `git rev-parse --git-path info/exclude`. Do not change `.gitignore`.

## 4. Give it to me

- On my computer: give only the name of the file and the conclusion, in a few lines. Do not print the whole diagnostic in the terminal.
- In a cloud session: send me the file in the conversation. If the session has no tool for that, put the complete diagnostic in your answer.

Then stop and wait for my decision. Do not start the correction.
