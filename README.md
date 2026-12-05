# harness-starter

A starting point for building software with an AI coding agent (Claude Code), whatever the stack.

An agent is a model plus a harness: the rules, tools and context around it. The model matters less than what you want, how you specify it, and how you frame it. This template is that harness, ready to copy. It holds no application code: choosing the stack is the first milestone of your spec.

## What's inside

| File | What it's for |
|---|---|
| `spec.md` | The spec: the single source of truth for what you build, for whom, and by when |
| `AGENTS.md` | The map of the repo and its rules, read by the agent at the start of every session |
| `CLAUDE.md` | Points Claude Code to `AGENTS.md` |
| `RULES.md` | The 10 rules of thumb behind this template |
| `.claude/settings.json` | Claude Code starts in plan mode; hooks enforce the rules that must always hold |
| `.claude/hooks/` | The hooks: no reading `.env`, no force-push, AGENTS.md kept short |
| `scripts/check-agents-md.sh` | Fails when `AGENTS.md` grows past 150 lines |
| `.github/workflows/check.yml` | Runs that check on every push |
| `docs/` | Where the details live; `docs/pipelines.md` gives a default path per type of software |

## Setup

Made for Ubuntu 26, which ships bash and python3 (the hooks use both). You also need:

- git and a GitHub account;
- [Claude Code](https://docs.claude.com/en/docs/claude-code), signed in.

## Use it in 5 steps

1. On GitHub, click **Use this template**, name your repo, and clone it.
2. Fill in `spec.md`: the problem, the one person you build for, a date, the smallest live version, and what's out of scope.
3. Run `claude` in the repo. It starts in plan mode: it reads and proposes, and changes nothing until you approve (Shift+Tab switches modes).
4. Work one milestone at a time. Tick it in `spec.md`, and update `AGENTS.md` and `docs/` in the same commit as the code.
5. Ship the first milestone live within 7 days.

## License

MIT, see `LICENSE`.
