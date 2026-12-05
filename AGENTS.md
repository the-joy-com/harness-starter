# AGENTS.md

For anyone, person or coding agent, opening this project for the first time. It says what the project is and where things go; the details live in the docs indexed below. Keep it under 150 lines: `scripts/check-agents-md.sh` fails past that.

## What the project is

<!-- One paragraph, once M0 is done. Until then: -->
A new project. What it is, for whom and by when is in `spec.md`, the single source of truth.

## Stack

<!-- Filled in at M0: language, framework, database, hosting. -->
Not chosen yet (milestone M0 in `spec.md`).

## Repository map

```
.claude/settings.json    Claude Code settings: plan mode by default, the hooks
.claude/hooks/           guard.sh (no .env, no force-push), check-on-stop.sh (AGENTS.md length)
.github/workflows/       check.yml: the AGENTS.md length check on every push
docs/                    the details, one topic per file
scripts/                 check-agents-md.sh
spec.md                  the spec and the milestones
RULES.md                 the rules of thumb behind this setup
```

## Docs index

- [`docs/pipelines.md`](docs/pipelines.md): a default path per type of software, and where AI breaks.

## Rules

- Read `spec.md` before proposing anything; work only on the current milestone.
- Propose a plan and wait for approval before changing files.
- Update this file, `docs/` and `spec.md` in the same commit as the code they describe.
- A task is done when it was checked: a test passes, or a manual check is written down and done.
- Small commits, one change each, with a message saying why.
- Never read or print `.env`; secrets go in `.env`, their names in `.env.example`.
- Never force-push.
- Every outside service or AI is reached through one interface file of its own, so changing provider changes one file.
- Ask before anything that costs money or can't be undone.

## Commands

```sh
bash scripts/check-agents-md.sh    # AGENTS.md length check
```
