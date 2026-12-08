# skills

My working rules for [Claude Code](https://code.claude.com/docs), packaged as a plugin: how to write code, use Git, run a project and write documentation.

I used to repeat these rules in every new project, and they drifted from one project to the next. They now live in one versioned place.

## Install

Requires Claude Code 2.1.292 or later.

```
claude plugin install kanason --marketplace LeMages/skills
```

This enables the plugin in all projects on the machine. To receive updates automatically, run `/plugin` in Claude Code, open **Marketplaces**, select `kanason-skills` and turn on auto-update.

For cloud sessions, add this repository as a marketplace at [claude.ai/customize/plugins](https://claude.ai/customize/plugins), then add the `kanason` plugin. It also syncs to Claude Code in the terminal, so use only one of the two methods on a given machine.

## Skills

| Skill | Role | Trigger |
|---|---|---|
| `/kanason:init` | Add my rules, settings and contribution notice to a project | Manual |
| `/kanason:commit` | Create branches and commits | Automatic |
| `/kanason:pull-request` | Check a branch and open its pull request to `dev` | Automatic |
| `/kanason:cadrage` | Discuss a project, write its scoping note and give the commands that create the repository | Automatic |
| `/kanason:livrer-phase` | Deliver one phase of the note, with a progress table to resume from | Manual |
| `/kanason:diagnostic` | Find the cause of a problem in a file, without changing the project | Manual |
| `/kanason:release` | Set up versions, or prepare a move to staging or production | Manual |
| `/kanason:documentation` | README, environment variables and architecture decisions | Automatic |
| `/kanason:rapport` | Report on a finished phase | On request |
| `/kanason:python` | Python tooling, structure, typing, validation, errors and tests | Automatic |
| `/kanason:rust` | Rust tooling, structure, validation, errors and tests | Automatic |
| `/kanason:vue` | Vue components, forms, responsive layout and wireframes | Automatic |
| `/kanason:sql` | Tables, migrations and queries for PostgreSQL and SQLite | Automatic |
| `/kanason:api` | API layers, and common response and error format between services | Automatic |

Manual skills run only when I type their command. Automatic skills load when the work needs them.

## Start a project

| Step | Where | Action | Result |
|---|---|---|---|
| 1 | Conversation | Discuss the project | Scoping note, divided into phases |
| 2 | Terminal | Run the commands given with the note | Repository, branches and protection rules |
| 3 | Claude Code | `/kanason:init` | Rules, settings and contribution notice |
| 4 | Claude Code | `/kanason:release` | Automatic versions |
| 5 | Claude Code | `/kanason:livrer-phase 1` | First phase. Repeat for each phase |

Steps 3 to 5 each end with a pull request to merge into `dev` before the next one.

Run `/kanason:release` again before each move to staging or production. It announces the next version and writes the pull request.

More skills are added over time. The plan is in [docs/cadrage.md](docs/cadrage.md) (in French).

## Contributing

Contributions must follow the rules in [CLAUDE.md](CLAUDE.md): branch from an up-to-date `dev`, use [Conventional Commits](https://www.conventionalcommits.org), and open the pull request to `dev`.

## License

[MIT](LICENSE)
