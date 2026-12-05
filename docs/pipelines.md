# Pipelines by type of software

The core is the same for every type: **discovery → spec (`spec.md`) → smallest live version → use it yourself daily → next milestone.**

| Type | Sensible default | First milestone | Where AI breaks |
|---|---|---|---|
| Content or showcase site | Static site or server-rendered pages, cheap hosting | One live page | Rarely |
| CRUD web app (tools, internal SaaS) | One framework, one Postgres database, managed authentication | One flow from start to finish, for one user | Authentication, data migrations, deployment |
| AI app or agent | A model behind an interface, a cost ledger, confirmation before any action | One task done end to end, with a cost cap | Made-up facts, drift, cost |
| Automation or integration | A script, then a scheduled job | One run that works | Credentials, rate limits |

## Before you build: selling

Test the problem with real people before building. A landing page with a waitlist can be the first milestone: it is live, it is used, and it tells you whether to go on.

## Where AI breaks, and what to do

- **Authentication and payments:** use a managed service; never let the agent write its own.
- **Data migrations:** one new migration file per change, never edit an applied one; back up before running.
- **Deployment:** write the steps in `docs/` the first time, then ask the agent to follow them.
- **Made-up facts:** ask for the source (a file, a doc page), and check it.
- **Cost:** a spending cap at the provider, and a warning before any paid run.
