---
name: documentation
description: My rules for README files, environment variables, architecture decisions and other project documentation. Use when creating a project, when adding or changing a command, a variable, a port, a requirement, a visible feature or the folder structure, and when writing any documentation.
---

# Documentation

## When

- Update the documentation in the same pull request as the code, never later.
- Update the `README.md` as soon as one of these changes: command, environment variable, port, requirement, visible feature, folder structure.
- Give a new project a complete README in its first pull request that contains code.

## README

Someone who clones the repository must be able to run the project by copying the commands. Use this order, and skip a section only when it has no content:

1. Name, and what the project does and for whom, in a few sentences
2. Requirements, with their versions
3. Installation
4. Run
5. Configuration
6. Tests and checks
7. Structure: the main folders and their role
8. Contributing
9. License

- Configuration: a table with the name, role, whether it is required, and an example. Keep `.env.example` up to date with the same variables and no real secret.
- Project with an interface: add a screenshot of the main screen, and replace it only when this screen really changes. If you cannot take one, say so. Never use a fake one.

## Commands

- Put exactly one command in each code block, so that the copy button copies one command. A long command on several lines stays in one block.
- Put the output of a command in a separate block, never with the command.
- Run every command before writing it, from a clean clone when it installs or starts the project. If one cannot be run, say it in the pull request. Never invent one.
- When a command differs between Windows and Linux, give both.

## Architecture decisions

Write a page in `docs/adr/` for a decision that is hard to reverse or that a newcomer would question. Name it `NNNN-short-title.md`, and keep it within one page: context, decision, alternatives, consequences. Never rewrite an old decision: add a new page that replaces it, and link both.

## Style

- English, in the first person as if I wrote it. Scoping notes and reports are the exception: they are in French.
- Short and factual sentences. No emojis, no marketing tone.
- Write each piece of information in one place. The README links to `docs/` for the details.
