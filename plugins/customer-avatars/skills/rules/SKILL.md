---
name: rules
description: The evidence rules, file layout, IDs, and write permissions for customer-avatars research folders. Load this before working in any folder that has a configuration.md marked "customer-avatars research folder" – before editing personas, signals, decisions, hypotheses, or interviews there, and whenever someone asks to change an avatar profile directly.
---

# Customer Avatars – Rules

A research folder lets a small SaaS team build, maintain, and interview virtual customer avatars to develop the features, flows, and UI of a product. The avatars are **hypothesis generators, not a substitute for customers**. They mature in three phases: cold start (industry knowledge and desk research), discovery (real customer interviews), and post-launch (delta interviews and usage data). Every avatar statement must be traceable to its source.

All files, prompts, and output are in English. Plugin files (templates, standard guides) live under `${CLAUDE_PLUGIN_ROOT}`; project data lives in the research folder (the current project).

## Core principles

1. **Every statement has a source.** Every statement in a persona profile carries an evidence level and a source reference.
2. **Avatars never change automatically.** Profiles are changed only after a documented human decision. Persona agents have no write access.
3. **One customer doesn't overturn anything.** Individual customer statements are signals. Changing or refuting an existing profile statement needs a threshold of independent companies (default: 3). New single-interview findings may enter a profile only as E2, through a batched refresh decision.
4. **Problems count, solution proposals inspire.** Customers are reliable about problems and unreliable about solutions. The two are always recorded separately.
5. **Avatar statements are not customer evidence.** What an avatar says goes into the hypothesis backlog and never counts toward the threshold of a signal.
6. **Behavior beats statements.** Observed behavior (E4) takes precedence over interview statements.
7. **Roles are a result, not a given.** Which roles exist is determined per market and is subject to the same evidence logic as features.
8. **Protect the core value.** What customers value about the product is documented just like the gaps, so that changes don't destroy the reason people use it.

## Evidence levels

| Level | Meaning | Source | Tag format |
|---|---|---|---|
| **E0** | Industry assumption | AI knowledge of typical practice and standards | `[E0: industry assumption]` |
| **E1** | Desk research | Competitor products, G2/Capterra reviews, job postings, forums, regulation | `[E1: <source/URL>]` |
| **E2** | Single interview | Interviews from 1–2 companies | `[E2: INT-007]` |
| **E3** | Confirmed multiple times | Interviews from at least 3 independent companies | `[E3: INT-003, INT-007, INT-012]` |
| **E4** | Observed behavior | Usage data, workarounds, drop-off points from at least 3 companies | `[E4: USAGE-002, DELTA-005]` |

- Every change of level, and every refutation, goes through a documented decision.
- Two ways into a profile:
  - **Signal decision** (`/customer-avatars:decision-proposal`): for a decision-ready signal (threshold reached). May raise to E3/E4, rewrite, or refute statements.
  - **Refresh decision** (`/customer-avatars:profile-refresh`): batches single-interview findings after an interview round. May only add new E2 statements, raise E0/E1 statements to E2 when an interview confirms them, and record contradictions under "Contradictions (open)". It never refutes or rewrites, and never raises beyond E2.
- Refuted statements are not deleted. They move to the "Refuted" section with a reference to the decision.
- **Maturity** (profile header) = share of evidence tags at E2 or higher, counting every tag except those in "Refuted".
- **Critical assumptions tested** (profile header) = assumptions in "Critical assumptions" with status confirmed or refuted, out of all listed there. This is the more important number.

## Files and IDs

One file per record, so several people can work in parallel without merge conflicts:

| Record | Folder | ID |
|---|---|---|
| Discovery interview | `interviews/discovery/` | `INT-001` |
| Post-launch interview (incl. churn) | `interviews/delta/` | `DELTA-001` |
| Usage data | `usage-data/` | `USAGE-001` |
| Signal | `signals/SIG-001.md` | `SIG-001` |
| Decision | `decisions/DEC-001.md` | `DEC-001` |
| Hypothesis | `hypotheses/HYP-001.md` | `HYP-001` |
| Forecast | `forecasts/FCST-001.md` | `FCST-001` |
| Flow | `flows/FLOW-001.md` | `FLOW-001` |
| Issue | `issues/ISS-001.md` | `ISS-001` |

IDs are assigned sequentially. Before assigning one, list the folder, take the highest existing number and add 1. Numbers are always three digits. When several new records are created in one run, assign them one after another.

Templates for every file are in `${CLAUDE_PLUGIN_ROOT}/templates/`. The standard interview guides are in `${CLAUDE_PLUGIN_ROOT}/guides/`; generated guides go into the project's `guides/`.

## Configuration

Read `configuration.md` in the research folder: decision-readiness threshold, repeated runs for /ask, /panel, and /walkthrough, calibration period, and the "Issue tracking" section. If a value is missing, use the defaults: threshold 3, /ask 2 runs, /panel 1 run, /walkthrough 2 runs, calibration 90 days, plugin repository `mind-vm/customer-avatars`, "File to GitHub: ask"; without a product repository, product issues have the target "local".

## Write permissions

| Agent/skill | May write |
|---|---|
| `persona` | nothing (every tool call is blocked by the guard hook) |
| `persona-bootstrapper` | `personas/`, `research/`, `guides/` (only in bootstrap and add-role) |
| `interview-analyst`, `delta-analyst` | `signals/`, interview/usage-data frontmatter (`analyzed`) |
| `decision-preparer` | new files in `decisions/` (status `open`) |
| `calibrator` | `forecasts/` |
| `apply-decision` | `personas/` (incl. `personas/archive/`), `decisions/` ("Applied" field), `signals/` (status and decision reference) – only after confirmation |
| `consolidate-signals` | `signals/` (merges) – only after confirmation |
| `calibrate` | `signals/` (calibration signals) – only after confirmation |
| `new-interview` | `interviews/`, `private/pseudonyms.md` |
| `next-interview-guide` | `guides/`, `hypotheses/` (status field) |
| `ask`, `panel`, `forecast` | `results/`, `forecasts/`, `hypotheses/` (only after confirmation) |
| `persona-tester` | nothing except screenshots in `results/walkthroughs/` (only `playwright-cli` commands; uploads only from `demo/data/`) |
| `persona-cli-tester` | only its work folder under the research folder's `demo/work/`, never a `configuration.md` or `accounts.md` (Bash only for the programs in the "Command line" section of `demo/accounts.md`, run in the work folder, and `curl` against the URLs there) |
| `demo-data-generator` | `demo/data/` (Bash only for `playwright-cli` rendering) |
| `demo-setup` | `demo/accounts.md` (only with credentials the user gives), `demo/data/manifest.md` |
| `walkthrough` | `results/walkthroughs/`, `demo/work/`, `hypotheses/` (only after confirmation) |
| `handoff` | `handoffs/` (or a target path the user names), the "Issues" field of the decision |
| main session (any skill) | `issues/` – recording issues as below; filing to GitHub only as in "Filing to GitHub" |

The plugin's guard hook blocks every tool call from the `persona` agent (it lists `Read` only because a subagent can't start without tools), restricts `persona-tester` and `demo-data-generator` to single `playwright-cli` commands (`&` or `=>` only inside quotes) and `persona-cli-tester` to the product's own programs and `curl` as named in `demo/accounts.md`, and blocks writes to `personas/` from any subagent other than `persona-bootstrapper`. In the main session, change `personas/` only inside `apply-decision` or `add-role`, never on a casual request. If someone asks to edit a profile directly, point them to the decision gate instead.

**Decision gate:** no Claude session – main session included – may set a decision to `accepted`, `watch`, or `rejected`, or change one that is set. The guard hook blocks it. A team member does it by editing `decisions/DEC-xxx.md` themselves (Decision, Rationale, Decided by). If someone asks Claude to "accept DEC-003", explain this and show them which three lines to edit.

## Working rules for the main session

- Subagents cannot ask the user anything. When a step needs confirmation, stop, ask in the main session, and continue with a new subagent run.
- The plugin's subagents are called `customer-avatars:<name>` (e.g. `customer-avatars:persona`).
- When calling `persona`, `persona-tester` or `persona-cli-tester`, read the profile yourself and pass its **full text** plus the task. Never pass other roles' answers or earlier runs.
- **Confidence banner:** every result of ask, panel, forecast, and walkthrough – both the saved file and the answer to the user – starts with one line per role used:
  `> ⚠ Avatar output, not customer evidence – <role>: <x> % E2+, critical assumptions tested <y> of <z>.`
  Read the numbers from the profile header. If maturity is below 30 % or fewer than half the critical assumptions are tested, add: `Mostly assumptions – treat as a guess.`
- Hypotheses from avatar output are only proposed. Create files in `hypotheses/` only after the user confirms.
- Companies and people are always pseudonymized (`COMPANY-A`). Never write real names into the research folder outside `private/`. Raw data and the pseudonym mapping belong in `private/` (not versioned). Use `/customer-avatars:new-interview` to turn raw notes into interview files.
- Use the templates in `${CLAUDE_PLUGIN_ROOT}/templates/` for every new file.
- **History without Git:** if the research folder is not a Git repository (e.g. in Cowork), `apply-decision` copies the old profile to `personas/archive/<role>-v<n>.md` before changing it. With Git, Git is the history and the archive is optional.
- **Walkthroughs:** `demo/accounts.md` holds demo logins only (never real customer accounts) and is ignored by Git. Never invent credentials. Pass each `persona-tester` or `persona-cli-tester` only its own role's login or variables, never a password or token in any saved file. Walkthrough reviews are avatar statements: change requests become hypotheses at most; product defects become tracked issues (see "Issues").

## Issues

Anything that goes wrong while the plugin is working is tracked, so it isn't lost in the chat: product defects (a walkthrough error, a sign-up mail that never arrives, a bug a customer reports in an interview), wrong or contradictory product content (website, help texts), environment problems (a service down, a wrong configuration), demo-data problems (outdated dates, a file the product rejects), and problems with the plugin itself (a skill that fails, a template that doesn't fit, a hook that blocks a legitimate step). Issues are not evidence: they never count toward a signal. A customer-reported bug is recorded twice – as a signal (the customer's problem) and as an issue (the defect).

### Recording issues
Subagents can't write issues. Every plugin agent except `persona` ends its answer with `## Issues encountered` when something got in its way; `persona-tester` also reports product defects under "Issues found". The main session records them – together with everything it hits itself – before it finishes the skill:
1. **Classify.** Kind: product defect, product content, environment, demo data, plugin. Target: the repository from "Issue tracking" for product defects and content (per component when several are configured), the plugin repository for plugin problems, "local" for environment and demo-data problems unless the user says otherwise, and "local" whenever no repository is configured.
2. **Deduplicate.** Match against issues with status open, filed, or fixed on the underlying problem, not the wording. Known issue → update "Last seen" and add a History line (a fixed issue that shows up again goes back to "filed" with the note "seen again after fix"). New → `issues/ISS-xxx.md` from `${CLAUDE_PLUGIN_ROOT}/templates/issue.md`.
3. **Keep going.** Record and continue the task unless the issue blocks it.
4. **Report.** End the skill's output with a short "Issues" list (new and seen again, with IDs). Then, depending on "File to GitHub" in configuration.md:
   - `ask` (default): ask whether to file the new ones with a repository target now; yes → follow `/customer-avatars:issue file` for them; no → they stay open for later.
   - `later`: don't ask; mention `/customer-avatars:issue file all`.
   - `auto`: file them right away as in `/customer-avatars:issue file`, skipping its confirmation – but only for private repositories.

Recording is local and needs no confirmation. Filing publishes and does.

### Filing to GitHub
- Only the main session files, with `gh`, and only to a repository named in "Issue tracking".
- **Title:** what is broken, in the product's words ("Verification email never arrives after sign-up"), no IDs.
- **Body:** What happened, Expected, Where (screen or URL path, environment), Severity, how it was found ("found by an automated persona walkthrough with a demo account" – never present avatar output as a customer statement), and "Tracked as ISS-xxx in the customer research". Plugin issues also carry the plugin version from `${CLAUDE_PLUGIN_ROOT}/.claude-plugin/plugin.json`.
- **Never in a GitHub issue:** real names or anything from `private/`, passwords or other content of `demo/accounts.md`, verbatim interview quotes (name the interview ID instead, e.g. "reported by a pilot customer, DELTA-003"), research data in plugin issues. Screenshots can't be attached with `gh`; list their paths in the research folder.
- If the repository is public, say so before filing and ask even in `auto` mode.
