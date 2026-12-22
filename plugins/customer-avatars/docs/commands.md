# Commands

All commands are `/customer-avatars:<name>`. Run them inside a research folder (except `help`).

## Set up and orient

| Command | What it does |
|---|---|
| `init [product]` | Create a research folder in the current directory |
| `status` | Where you are, what's open, and the next command to run |
| `help [question]` | Answer "how do I…" questions from this guide |
| `issue [list \| add … \| file … \| sync]` | Tracked issues: list, record, file on GitHub, sync back – see [Issues](issues.md) |
| `bootstrap` | Cold start: role register (you confirm), then researched E0/E1 profiles and a first interview guide |
| `add-role <name> <DEC-xxx>` | Add a role after an accepted decision |

## Ask the avatars

| Command | What it does |
|---|---|
| `ask <role> <question>` | One role, two independent runs, compared; proposes hypotheses |
| `panel <question or flows/FLOW-xxx.md> [roles: a, b]` | All (or named) roles independently; consensus and conflicts |
| `forecast <feature> [release: YYYY-MM-DD] [roles: a, b]` | Avatars predict usage before a release |
| `walkthrough <role or all> <flow file or task>` | Avatars use the real product in a browser, on the command line, or both in turn (flows with segments), and review the fit |
| `demo-setup [roles: …] [flows: …]` | Demo logins (or command-line credentials) per role and demo data for walkthroughs |

## Interviews and evidence

| Command | What it does |
|---|---|
| `next-interview-guide [discovery or delta] [roles: …] [minutes: 45]` | Next round's questions, prioritized by what's untested |
| `new-interview <private/file> [discovery, delta, or churn]` | Raw notes → pseudonymized interview file |
| `analyze-interview <file or all>` | Discovery interviews → signals, counted per company |
| `analyze-delta <file or all>` | Delta/churn interviews and usage data → signals |
| `consolidate-signals [role]` | Merge signals that describe the same problem (you confirm) |
| `calibrate` | Compare due forecasts with real behavior → calibration signals |

## Decisions

| Command | What it does |
|---|---|
| `profile-refresh <role or all>` | Refresh decision: this round's findings into the profiles as E2 |
| `decision-proposal <SIG-xxx or all>` | Decision proposal with options for decision-ready signals |
| `apply-decision <DEC-xxx>` | Apply a decision you made (diff first) – the only way profiles change |
| `handoff <DEC-xxx> [target path]` | Accepted decision → change `intent.md` for development, with evidence |

Deciding itself isn't a command: you edit `decisions/DEC-xxx.md` – see [Evidence and decisions](evidence-and-decisions.md#how-to-decide).

## Where things live in a research folder

| Path | Content |
|---|---|
| `configuration.md` | Threshold (default 3 companies), repeated runs, and issue tracking (GitHub repositories); its first line marks the folder – don't remove it |
| `product-intent.md` | The product idea |
| `personas/` | `roles.md` and one profile per role (`archive/` for old versions when the folder isn't in Git) |
| `research/` | Desk research with sources |
| `interviews/discovery/`, `interviews/delta/` | Pseudonymized interviews |
| `usage-data/` | Analytics summaries |
| `signals/`, `decisions/`, `hypotheses/` | One file per signal, decision, hypothesis |
| `flows/`, `forecasts/`, `guides/`, `handoffs/` | Flows, forecasts, generated interview guides, change intents |
| `issues/` | One file per tracked issue (defects, environment, demo data, plugin) with its GitHub link |
| `results/` | Avatar transcripts; `results/walkthroughs/` with reviews and screenshots |
| `demo/` | `accounts.md` (not in Git) and `data/` with its manifest |
| `private/` | Raw notes and the pseudonym mapping (not in Git) |
