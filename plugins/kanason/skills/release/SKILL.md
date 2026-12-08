---
name: release
description: Set up automatic versions in a project, or prepare a move to staging or production, without publishing anything.
disable-model-invocation: true
---

# Versions and releases

Request, when given: $ARGUMENTS

A version is published automatically when I merge into `main`. Never publish, tag, merge, or push to `staging` or `main` yourself.

If the project has no version system, go to "Set up". Otherwise, go to "Prepare". An existing project keeps its version system unless I ask to change it.

## Set up

1. Check the branches. A project that is deployed uses `dev`, `staging` and `main`. Otherwise, it uses `dev` and `main`. If one is missing, give me the commands to create it.
2. Create the branch `ci/release` with the `commit` skill.
3. Copy [templates/release.config.mjs](templates/release.config.mjs) to the root of the project, and [templates/release.yml](templates/release.yml) to `.github/workflows/`. Check that the versions used in the workflow are still current.
4. Keep the tags as the only source of the version. Never commit a version number back to a branch. If the project builds a file, a package or an image, put a fixed `0.0.0` in the repository, and write the version of the new tag during the build, in the release workflow.
5. Check the result with the simulation below.
6. Add a short `Releases` section to the README, then open the pull request with the `pull-request` skill.
7. Give me the next command, when the project has a scoping note: `/kanason:livrer-phase 1`.

## Prepare

The route is `dev` to `staging`, then `staging` to `main`, or `dev` to `main` without `staging`. If I did not name the target, deduce it from the commits that are waiting, and tell me.

1. Run `git fetch origin --tags`. List the commits between the source and the target. If there are none, stop.
2. Check that the CI of the source branch is green. If it is not, stop and tell me.
3. Simulate the version with the method below.
4. Look for the risky points: migrations, new environment variables, breaking changes, and what happens if we go back to the previous version.
5. Give me, in the conversation:
   - the version that will be published, or the reason why there is none;
   - the changes, in a few lines;
   - the risky points, and what I must do before and after the merge;
   - the title and the description of the pull request, each in its own block, in the format of the `pull-request` skill.

I open and merge this pull request myself. Remind me to choose "Create a merge commit", because a squash hides the commits that decide the version, and to keep the source branch.

## Simulate the version

Work in a temporary clone, never in the project:

1. Clone the repository with its tags, switch to the target branch, and merge the source branch with a merge commit.
2. Make this clone independent: create a bare repository in a temporary folder, use it as `origin`, and push the result and the tags to it. Never push to the real repository.
3. In the clone, remove from the semantic-release configuration every plugin except `commit-analyzer` and `release-notes-generator`, and keep their options. Commit this as `chore: simulation` and push it to the bare repository. Do not use the `--plugins` option: it drops the options, and a `!` is then ignored.
4. Run semantic-release with `--dry-run --no-ci` and `--repository-url` set to the bare repository.

For a move to `staging`, simulate the version that `main` would get.
