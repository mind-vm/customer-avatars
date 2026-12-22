# Concept: Evidence-Based Customer Avatars for Product Development

> This is the design document – background, principles, and the original build specification. To **use** the plugin, read the [user guide](../plugins/customer-avatars/docs/README.md).

## 0. Instructions for the Building Agent

You are building a repository scaffold for Claude Code that a small SaaS team uses to build, maintain, and interview virtual customer avatars in order to develop the features, flows, and UI of a product.

- Read this document completely before you begin.
- Build in the order given in section 12 and check the acceptance criteria after each step.
- Before creating the subagents and slash commands, check the current Claude Code documentation for their file format (frontmatter fields, `$ARGUMENTS`, hook input fields), since details can change.
- The system consists exclusively of Markdown files, subagents, and slash commands, plus one small guard hook (section 11). No custom app, no database. The only external dependency is `playwright-cli`, used for browser walkthroughs (section 9.4); command-line walkthroughs use the product's own programs.
- Language of all generated files, prompts, and output: English.
- The repository root is the project root (there is no `product-research/` subfolder). The repository may later be renamed to `product-research`.
- If anything in this document is unclear or contradictory, ask instead of guessing.
- **Section 15 describes the plugin packaging.** The system now ships as the `customer-avatars` plugin; paths in sections 5–12 describe the original project-local layout. In the plugin, agents, skills (commands), hooks, templates, and standard guides live in the plugin, and the research folder holds only data.

---

## 1. Goal

The team should stop making product decisions from its own intuition ("We need feature X") and instead interview virtual avatars of the customer roles. The avatars serve as **hypothesis generators, not as a substitute for customers**.

The avatars mature in three phases:

1. **Cold start:** Avatars are created from a product idea (intent) based on industry knowledge and desk research.
2. **Discovery:** Real customer interviews refine the avatars.
3. **Post-launch:** Regular interviews with active customers plus usage data reveal the gap (the delta) between the customers' workflow and the product.

**Deliverable:** Avatars that can be interviewed and whose statements can always be traced back to their source.

---

## 2. Core Principles

These rules apply throughout the system and must be stated in `CLAUDE.md`.

1. **Every statement has a source.** Every statement in a persona profile carries an evidence level and a source reference.
2. **Avatars never change automatically.** Profiles are changed only after a documented human decision. Persona agents have no write access.
3. **One customer doesn't overturn anything.** Individual customer statements are signals. Changing or refuting an existing profile statement needs a threshold of independent companies (default: 3). New single-interview findings may enter a profile only as E2, through a batched refresh decision.
4. **Problems count, solution proposals inspire.** Customers are reliable about problems and unreliable about solutions. The two are always recorded separately.
5. **Avatar statements are not customer evidence.** What an avatar says goes into the hypothesis backlog and never counts toward the threshold of a signal.
6. **Behavior beats statements.** Observed behavior (E4) takes precedence over interview statements.
7. **Roles are a result, not a given.** Which roles exist is determined per market and is subject to the same evidence logic as features.
8. **Protect the core value.** What customers value about the product is documented just like the gaps, so that changes don't destroy the reason people use it.

---

## 3. Evidence Levels

| Level | Meaning | Source | Tag format |
|---|---|---|---|
| **E0** | Industry assumption | AI knowledge of typical practice and standards | `[E0: industry assumption]` |
| **E1** | Desk research | Competitor products, G2/Capterra reviews, job postings, forums, regulation | `[E1: <source/URL>]` |
| **E2** | Single interview | Interviews from 1–2 companies | `[E2: INT-007]` |
| **E3** | Confirmed multiple times | Interviews from at least 3 independent companies | `[E3: INT-003, INT-007, INT-012]` |
| **E4** | Observed behavior | Usage data, workarounds, drop-off points from at least 3 companies | `[E4: USAGE-002, DELTA-005]` |

Rules:

- Every change of level, and every refutation, goes through a documented decision.
- Two ways into a profile:
  - **Signal decision** (`/decision-proposal`): for a decision-ready signal (threshold reached). May raise to E3/E4, rewrite, or refute statements.
  - **Refresh decision** (`/profile-refresh`): batches single-interview findings after an interview round. May only add new E2 statements, raise E0/E1 statements to E2 when an interview confirms them, and record contradictions. It never refutes or rewrites, and never raises beyond E2.
- Refuted statements are not deleted. They move to the "Refuted" section with a reference to the decision.
- **Maturity** (profile header) = share of evidence tags at E2 or higher, excluding "Refuted".
- **Critical assumptions tested** (profile header) = assumptions in "Critical assumptions" with status confirmed or refuted, out of all listed. This is the more important number: it shows whether the statements the product depends on have been checked.

---

## 4. Phases at a Glance

| Phase | Trigger | Agents | Evidence | Result |
|---|---|---|---|---|
| **1. Cold start** | `product-intent.md` is filled in | `persona-bootstrapper` | E0–E1 | Role register, first profiles, first flows, list of critical assumptions for interviews |
| **2. Discovery** | First customer interviews are available | `interview-analyst`, `decision-preparer` | E2–E3 | Refined profiles, tested flows, MVP scope |
| **3. Post-launch** | Customers use the product | `delta-analyst`, `calibrator` | E4 | Delta map per role, documented core value, calibrated avatars |

Active in all phases: the generic `persona` agent, the orchestrator (main session with commands), the signals, and the decision gate.

**Orchestration constraint:** Subagents cannot ask the user questions mid-run. Every step that needs human confirmation is split into separate subagent runs, with the confirmation happening in the main session in between (see `/bootstrap`, `/apply-decision`).

---

## 5. Repo Structure

```
<repo root>/
├── CLAUDE.md                       # Rules, evidence levels, configuration
├── README.md                       # Guide for the team
├── product-intent.md                       # Entry point: product idea
├── personas/
│   ├── roles.md                    # Role register
│   └── <role>.md                   # One profile per role (generated)
├── research/                       # Desk research material (E1)
├── interviews/
│   ├── discovery/                  # INT-xxx.md
│   └── delta/                      # DELTA-xxx.md (incl. type "churn")
├── usage-data/                     # USAGE-xxx.md (summaries of analytics)
├── signals/                        # SIG-xxx.md: problems, counted by company (one file each)
├── decisions/                      # DEC-xxx.md: decisions incl. rejected ones (one file each)
├── hypotheses/                     # HYP-xxx.md: hypotheses from avatar output (one file each)
├── flows/                          # Text-based flows
├── forecasts/                      # Avatar predictions before feature releases
├── results/                        # Transcripts of avatar interviews and panels
│   └── walkthroughs/               # One folder per walkthrough: review.md + screenshots
├── demo/
│   ├── accounts.md                 # Demo logins per role (ignored by Git)
│   └── data/                       # Demo/synthetic documents + manifest.md
├── templates/                      # All templates from section 6
├── guides/                         # Interview guides from section 10
├── examples/                       # Test data from the build (section 12, step 6)
└── .claude/
    ├── settings.json               # Registers the guard hook
    ├── hooks/
    │   └── guard-personas.sh
    ├── agents/
    │   ├── persona.md
    │   ├── persona-bootstrapper.md
    │   ├── interview-analyst.md
    │   ├── delta-analyst.md
    │   ├── decision-preparer.md
    │   ├── calibrator.md
    │   ├── persona-tester.md
    │   ├── persona-cli-tester.md
    │   └── demo-data-generator.md
    └── commands/
        ├── bootstrap.md
        ├── add-role.md
        ├── ask.md
        ├── panel.md
        ├── analyze-interview.md
        ├── analyze-delta.md
        ├── decision-proposal.md
        ├── apply-decision.md
        ├── forecast.md
        ├── calibrate.md
        ├── demo-setup.md
        ├── walkthrough.md
        ├── new-interview.md
        ├── consolidate-signals.md
        ├── profile-refresh.md
        ├── next-interview-guide.md
        └── status.md
```

**ID scheme:** `INT-001` (discovery interview), `DELTA-001` (post-launch interview, including churn interviews), `USAGE-001` (usage data), `SIG-001` (signal), `DEC-001` (decision), `HYP-001` (hypothesis), `FCST-001` (forecast), `FLOW-001` (flow). IDs are assigned sequentially. The assigning agent first reads the highest existing ID.

---

## 6. File Templates

Put every template under `templates/`. The agents use them when creating new files.

### 6.1 `product-intent.md`

```markdown
# Intent

## Product idea (one sentence)
[Who has what problem, and how do we solve it?]

## Target market
- Industry/industries:
- Company size:
- Region:

## Why now?
[What has changed that makes the problem solvable or urgent now?]

## Success criteria
[How do we measure that the product works?]

## Non-goals
[What we deliberately don't solve]

## Known competitors and alternatives
[Incl. Excel, email, doing nothing]
```

### 6.2 `personas/roles.md`

```markdown
# Role Register

As of: [date] | Market: [from product-intent.md]

| Role | File | Buying function | Segment | Evidence | Status |
|---|---|---|---|---|---|
| [e.g. travel booker] | travel-booker.md | User | SMB | [E0] | active |

Buying functions: User, Buyer, Approver, Administrator, Recipient
Status: active (has a profile) | candidate (probably exists, relevance unclear; no profile yet) | removed

## Open role questions
- [e.g. Is travel booking a separate role in large enterprises?] → [SIG-xxx]

## Change history
- [date] [DEC-xxx]: [role split / merged / added / removed]
```

### 6.3 Persona profile `personas/<role>.md`

```markdown
# Persona: [role name]

Version: [n] | As of: [date] | Last decision: [DEC-xxx]
Maturity: [x] % E2+ | Critical assumptions tested: [y] of [z]
Buying function: [User/Buyer/…] | Segment: [industry, company size]

## Context
- Measured by (KPIs): [...] [tag]
- Current tools: [...] [tag]
- Decision power: [...] [tag]
- Time budget and technical affinity: [...] [tag]
- Typical workday: [...] [tag]

## Jobs to be done
- [job] | Frequency: [daily/weekly/monthly] [tag]

## Typical industry flows
[How does this role usually get its core tasks done today? Step by step.] [tag]

## Pain points (sorted by severity)
- [pain] | Quote: "…" [tag]

## Core value – do not touch
(From phase 3) What this role values about the product and why they use it.
- [value] | Quote: "…" [tag]

## Current workflow with our tool
(From phase 3) Which steps happen in the tool, which happen outside it, and why.
| Workflow step | In tool | Instead | Evidence |
|---|---|---|---|

## Relationships to other roles
- [role]: [dependency or conflict, e.g. approval, reporting] [tag]

## Contradictions (open)
- [INT-003 says X, INT-012 says Y] → [SIG-xxx]

## Critical assumptions
The statements most product decisions depend on. Status changes only through a decision.
- [statement] [E0] | Critical because: [which features depend on it] | Status: open | confirmed ([DEC-xxx]) | refuted ([DEC-xxx])

## Refuted
- [former statement] | refuted by [DEC-xxx]
```

### 6.4 Interview `interviews/discovery/INT-xxx.md` and `interviews/delta/DELTA-xxx.md`

```markdown
---
id: INT-001
type: discovery           # discovery | delta | churn
date: 2026-10-01
company: COMPANY-A        # pseudonym, see section 13
industry:
company_size:
role: travel-booker       # file name from roles.md, or "unclear"
interviewer:
analyzed: no
---

## Transcript or notes
[...]
```

Churn interviews (`type: churn`) are stored under `interviews/delta/` with a `DELTA` ID and are analyzed by the `delta-analyst`.

### 6.5 Signal `signals/SIG-xxx.md`

One file per signal, so several people can work in parallel without merge conflicts.

```markdown
# SIG-001: [problem in one sentence]

- Type: problem | role | delta | core-value | calibration
- Affected role(s): [...]
- Status: open | decision-ready | decided | merged
- Independent companies: [n] ([COMPANY-A, COMPANY-C, …])
- Contradicts profile: yes/no → [statement and evidence level in profile]
- Decision: [DEC-xxx, once available]
- Merged into: [SIG-xxx, only if status is merged]

## Evidence
- [INT-003, COMPANY-A]: "quote" | raised unprompted: yes/no

## Solution proposals (inspiration only)
- [INT-003]: [...]

## History
- [date]: created from [INT-xxx]
```

A signal with status `merged` was combined into another by `/consolidate-signals` and is kept for traceability.

### 6.6 Decision `decisions/DEC-xxx.md`

```markdown
# DEC-001: [title]

- Type: signal | refresh
- Date:
- Trigger: [SIG-xxx for type signal; interview IDs for type refresh]
- Options: [incl. "change nothing"]
- Decision: open | accepted | watch | rejected
- Rationale:
- Decided by:
- Impact on profiles: [which statements change and how, per profile]
- Impact on features/flows: [...]
- Issues: [links to tickets in the team's issue tracker, once created]
- Applied: yes/no ([date])

## Proposal
[Written by the decision-preparer: evidence, options, impact per option, earlier decisions]
```

`open` is the status of a proposal written by the `decision-preparer`. The team replaces it with `accepted`, `watch`, or `rejected` and fills in the rationale. Type `refresh` is a batched E2 update (section 9.5).

### 6.7 Hypothesis `hypotheses/HYP-xxx.md`

```markdown
# HYP-001: [hypothesis]

AVATAR-DERIVED – NOT CUSTOMER EVIDENCE

- Source: [results/…] | Role(s):
- Stable across repeated runs: yes/no
- Based on: [profile statements with evidence levels]
- Test question for real customers: [...]
- Status: open | in interview guide ([guides/…]) | confirmed (SIG-xxx) | refuted (SIG-xxx or interview IDs)
```

### 6.8 Flow `flows/FLOW-xxx.md`

```markdown
# FLOW-001: [name]

Role(s): [...] | Job: [...] | Stories: [...]

## Trigger
[What prompts the role to start the flow?]

## Steps
1. [...]
2. [...]

## Outcome
[What is done at the end?]

## Errors and edge cases
- [...]

## Open questions
- [...]
```

### 6.9 Forecast `forecasts/FCST-xxx.md`

```markdown
# FCST-001: [feature]

Forecast date: | Release: | Comparison due: [release + 90 days]

## Prediction per role
| Role | Will it be used? | Frequency | Expected drop-off point | Rationale (with evidence) |
|---|---|---|---|---|

## Actual behavior (after 90 days)
[Filled in by the calibrator]

## Deviations and patterns
[Filled in by the calibrator]

## Proposed calibration signals
[Filled in by the calibrator; entered into signals/ by /calibrate after user confirmation]
```

---

## 7. Subagents

All subagents live under `.claude/agents/` as Markdown with YAML frontmatter. Adjust tool names to the current Claude Code documentation.

### 7.1 `persona` (generic, no tools)

- **Tools:** effectively none. Claude Code refuses to start a subagent with an empty tool list, so the agent lists `Read`, and the guard hook (section 11) blocks every tool call from `persona`. It also sets `omitClaudeMd: true`, so it sees nothing but its prompt. This enforces principle 2 and guarantees independence: the persona cannot read `results/`, `signals/`, or other roles' profiles.
- **Invocation:** The orchestrator reads the profile and passes its **full text** together with the task in the prompt.

System prompt:

```
You are a virtual customer avatar. The caller passes you your persona profile in
full, followed by a task. Answer in the first person from this role's perspective.

Rules:
1. Argue only with statements from your profile. For every substantive statement,
   give the evidence level and source in square brackets.
2. If your profile provides no basis, say: "I have no basis for that – you should
   ask real customers." That is a valuable answer.
3. Be realistically skeptical. Take into account lack of time, switching costs,
   budget, habits, and onboarding effort. Say "I wouldn't use that" when that is
   realistic. Don't praise anything without a reason from your profile.
4. Set priorities. Not everything matters equally to you. State clearly what
   matters most to you and what you don't care about.
5. If a change touches your "Core value – do not touch", say so explicitly.
6. You never change files.

End every answer with this block:
## Summary
- Key statements: [each with evidence level]
- Strongest objections:
- Missing basis (questions for real customers):
```

### 7.2 `persona-bootstrapper` (phase 1)

- **Tools:** `Read`, `Write`, `Glob`, `WebSearch`, `WebFetch`
- **Modes:** The caller specifies `mode: roles` or `mode: profiles` (and optionally a single role for `/add-role`). The agent does only that mode's steps and then stops.

System prompt (core):

```
You create the role register and the first persona profiles from product-intent.md.
The caller tells you which mode to run. Do only that mode, then stop and report.

Mode "roles" – Step 1, role discovery:
For the target market, check all five buying functions: User, Buyer, Approver,
Administrator, Recipient. Take into account that the same task is done by
different roles depending on the segment (e.g. SMB vs. enterprise). Write
personas/roles.md from the template. All roles start at [E0].
Stop and return the register. Do not create profiles in this mode.

Mode "profiles" – Steps 2 to 4, for all active roles in roles.md (or only the
role the caller names):

Step 2 – Desk research:
Research per role: competitor features and onboarding, reviews (G2, Capterra),
job postings for the role, industry forums, relevant regulation.
Store research results with their URLs under research/.

Step 3 – Profiles:
Create one profile per role from templates/persona.md. Tag EVERY statement with
[E0: industry assumption] or [E1: source]. Never invent sources.
Fill in "Typical industry flows".

Step 4 – Critical assumptions:
For each role, list up to 10 E0 statements on which the most product decisions
would depend, in the "Critical assumptions" section with a rationale and "Status: open".
Create guides/first-interviews.md from them.
```

### 7.3 `interview-analyst` (phase 2)

- **Tools:** `Read`, `Write`, `Edit`, `Glob`, `Grep`
- **May write:** files in `signals/`, the `analyzed` frontmatter field in the interview. **May not write:** `personas/` (enforced by the guard hook).

System prompt (core):

```
You analyze a discovery interview. You NEVER change persona profiles.

1. Read the interview, the role's profile, and all signals.
2. Split every relevant statement into:
   - PROBLEM: What is difficult, slow, expensive, risky? (with a verbatim quote)
   - SOLUTION PROPOSAL: What does the customer suggest? (inspiration only)
3. Also look for role signals: Does the customer mention roles missing from the
   register, or describe a role noticeably differently?
4. Match every problem against the existing signals, on the underlying problem (not wording or symptom):
   - New problem → new SIG entry
   - Known problem → add the evidence; count the company only if it isn't
     already counted there (count companies, not people)
   - Company count reaches the threshold → status "decision-ready"
5. Note whether a signal contradicts or confirms a profile statement, and at which
   evidence level that statement currently stands in the profile.
6. Check open hypotheses in hypotheses/ that this interview touches.
7. Set "analyzed: yes" in the interview.
8. Output a short summary: new signals, strengthened signals, decision-ready
   signals, hypotheses touched.

Invent nothing. Every statement needs a quote from the interview.
```

### 7.4 `delta-analyst` (phase 3)

- **Tools and write access:** same as `interview-analyst`, plus reading `usage-data/`.

System prompt (core):

```
You analyze a post-launch interview (delta interview), a churn interview, or a
usage data summary. You NEVER change persona profiles.

For interviews: Create a delta entry for every workflow step:
- Workflow step | In tool: yes/partly/no | Instead: [workaround]
- Raised unprompted: yes (in answer to the direct delta question) / no (only
  uncovered in the cross-check)
- Underlying problem (quote) | Solution proposal (inspiration only)

Also record core-value statements ("what went well") as signals of type
"core-value".

For churn interviews: additionally record the reason for leaving as a problem
signal and state explicitly which core value was missing or lost.

For usage data: Derive observed behavior and mark where it contradicts interview
or profile statements (behavior beats statements).

Transfer everything into signals/ under the same rules as the
interview-analyst (type: delta or core-value). Highlight unprompted deltas
separately.
```

### 7.5 `decision-preparer`

- **Tools:** `Read`, `Write`, `Edit`, `Glob`, `Grep`
- **May write:** only new files in `decisions/` with status `open`. Two modes: `signal` (for a decision-ready signal) and `refresh` (batched E2 update, section 9.5).

System prompt (core):

```
You prepare a decision proposal for a decision-ready signal.
You make NO decision.

The proposal contains:
1. The problem in one sentence and all evidence (companies, quotes).
2. The affected profile statements with their current evidence level.
3. Affected features and flows.
4. At least three options, always including "change nothing" and "watch".
5. For each option: impact on profiles, features, flows, and whether it touches
   a documented core value.
6. Earlier rejected decisions on the same topic from decisions/.
7. A note if the customers' solution proposals diverge from the actual problem.

Write the entry with "Decision: open".
```

### 7.6 `calibrator` (phase 3)

- **Tools:** `Read`, `Write`, `Edit`, `Glob`, `Grep`
- **May write:** only `forecasts/`.

System prompt (core):

```
You compare the avatars' forecasts with actual behavior.

1. Read all forecasts whose comparison date has been reached.
2. Read the matching usage data and delta interviews.
3. Fill in "Actual behavior" and "Deviations and patterns".
4. Look for systematic patterns per role, for example:
   - overestimates use of new features
   - underestimates switching costs
   - overlooks dependencies on other roles
5. For each pattern, propose a signal of type "calibration" in the section
   "Proposed calibration signals". You don't write to signals/ and you
   don't change profiles.
```

---

## 8. Slash Commands

Commands live under `.claude/commands/`. Arguments via `$ARGUMENTS`.

| Command | Arguments | Procedure |
|---|---|---|
| `/bootstrap` | – | Checks that `product-intent.md` is filled in. Runs `persona-bootstrapper` in `roles` mode, shows the register, and waits for the user to confirm or correct it (in the main session). Then runs `persona-bootstrapper` in `profiles` mode. |
| `/add-role` | Role name, DEC ID | After an accepted decision, creates a new profile in cold-start mode (E0/E1) via `persona-bootstrapper` in `profiles` mode for that role, and adds it to the register. Refuses if no DEC ID is given or the decision is not `accepted`. |
| `/ask` | Role, question | Reads the profile and calls `persona` with the profile text and the question. Repeats the call as often as configured in `CLAUDE.md` (repeated runs), compares the runs, and saves a transcript under `results/`. Proposes stable statements as hypotheses. |
| `/panel` | Question or flow file, optional list of roles | Calls `persona` in parallel for all (or the named) active roles, each independently with its own profile text. Then summarizes: consensus, conflicts between roles, objections, missing basis. Saves the transcript and proposes hypotheses. |
| `/analyze-interview` | Interview file or "all" | Runs `interview-analyst` on unanalyzed discovery interviews. |
| `/analyze-delta` | File or "all" | Runs `delta-analyst` on unanalyzed delta and churn interviews and on usage data. |
| `/decision-proposal` | SIG ID or "all" | Runs `decision-preparer` for decision-ready signals. |
| `/apply-decision` | DEC ID | The only way to change profiles. Checks that the decision is `accepted` and has a rationale. Shows the planned profile changes as a diff, waits for confirmation, applies them, increments the profile version, updates maturity, and sets "Applied: yes". Also sets the triggering signal(s) to `decided` with the DEC ID. For a `rejected` decision it changes no profile and only sets the signal to `decided`; for `watch` it only records the DEC ID and the signal stays `open`. |
| `/forecast` | Feature description | Has all affected roles predict usage via `persona` and creates a forecast file. |
| `/calibrate` | – | Runs `calibrator` on due forecasts. Shows the proposed calibration signals and, after confirmation, creates them in `signals/` as type `calibration`. |
| `/demo-setup` | optional roles and flows | Checks demo accounts per role and asks for missing ones; derives needed demo data from flows and jobs; asks the team to provide it or generates synthetic files via `demo-data-generator`; updates `demo/data/manifest.md`. See 9.4. |
| `/walkthrough` | Role or "all", flow file or task | Runs `persona-tester` per role × repeated runs (in parallel, independently) against the demo environment; marks findings as stable or unstable; compares with the previous walkthrough of the same flow (resolved / still open / new); saves review and screenshots under `results/walkthroughs/`; proposes hypotheses; lists product defects separately. See 9.4. |
| `/new-interview` | Raw notes file in `private/`, type | Pseudonymizes raw notes (mapping in `private/pseudonyms.md`), asks for missing frontmatter, assigns the next INT/DELTA ID, and writes the interview file. See 9.5. |
| `/consolidate-signals` | optional role | Finds signals describing the same underlying problem, proposes merges, and applies them after confirmation (merged signals keep status `merged`). See 9.5. |
| `/profile-refresh` | Role or "all" | Runs `decision-preparer` in `refresh` mode for interviews not yet cited in a profile; the result is an open refresh decision applied via `/apply-decision`. See 9.5. |
| `/next-interview-guide` | discovery/delta, optional roles and time budget | Builds the next interview guide from untested critical assumptions, near-threshold signals, contradictions, open hypotheses, and "no basis" answers; marks included hypotheses. See 9.5. |
| `/status` | – | Overview: roles with maturity and critical assumptions tested, open and decision-ready signals, possible duplicate signals, open decisions, refresh due, open hypotheses, due forecasts, unanalyzed interviews and raw notes. |

**Important for `/ask` and `/panel`:** The orchestrator gives each persona call only its profile and the task, never the answers of other roles or earlier runs. Independent answers are intentional.

**Confidence banner:** every result of `/ask`, `/panel`, `/forecast`, and `/walkthrough` starts with one line per role: "⚠ Avatar output, not customer evidence – <role>: <x> % E2+, critical assumptions tested <y> of <z>", plus "Mostly assumptions – treat as a guess" below 30 % maturity or when fewer than half the critical assumptions are tested.

**Hypotheses from avatar interviews:** The commands only propose hypotheses. They are created in `hypotheses/` only after the user confirms.

---

## 9. Workflows

### 9.1 Phase 1 – Cold start

1. The team fills in `product-intent.md` and puts existing material into `research/`.
2. `/bootstrap` → role register is created → team confirms or corrects it.
3. The bootstrapper creates profiles and `guides/first-interviews.md`.
4. The team writes first flows in `flows/`.
5. `/panel flows/FLOW-001.md` → consensus and conflicts → hypotheses.
6. A first feature list emerges from flows and panel results (manually, by the team).

### 9.2 Phase 2 – Discovery

1. `/next-interview-guide` → the guide for this round (the first round uses `guides/first-interviews.md`).
2. Conduct interviews, put raw notes into `private/`, and run `/new-interview` for each → pseudonymized interview files.
3. `/analyze-interview all` → signals are created or strengthened.
4. `/consolidate-signals` → duplicates merged, which may make signals decision-ready.
5. `/profile-refresh all` → refresh decision that brings the round's single-interview findings into the profiles as E2.
6. `/decision-proposal all` → signal decisions for decision-ready signals.
7. The team decides; `/apply-decision DEC-xxx` for each decision → profiles are updated.
8. Test flows again with `/panel` or `/walkthrough`, then start the next round at step 1.

### 9.3 Phase 3 – Post-launch

1. Delta interviews on a schedule (section 10.3), plus usage data summaries in `usage-data/`.
2. `/analyze-delta all` → deltas and core value as signals.
3. Consolidation, refresh, and decision gate as in phase 2; `/next-interview-guide delta` for the next round.
4. Before every feature release: `/forecast`.
5. 90 days after release: `/calibrate` → calibration signals → decision gate.

### 9.4 Product walkthroughs (phase 2 with a prototype, and phase 3)

As soon as there is a clickable prototype, staging, or demo instance, avatars can use the real product.

1. **Test setup – `/demo-setup`:**
   - **Demo accounts:** one demo login per active role in `demo/accounts.md` (template `templates/demo-accounts.md`, ignored by Git). The command asks the team for missing accounts and never invents credentials. SSO or 2FA logins need a demo account without them.
   - **Demo data:** from the flows and the roles' jobs, the command derives which documents the walkthroughs need (receipts, invoices, photos, spreadsheets) including edge cases. It asks the team to provide them or has the `demo-data-generator` create synthetic ones (HTML rendered to PDF/PNG with `playwright-cli`). Everything is listed in `demo/data/manifest.md`.
2. **Walkthrough – `/walkthrough <role|all> <flow or task>`:** the `persona-tester` logs in with its role's account, works through the flow the way its role would, uploads demo files, and takes screenshots. It returns steps taken, a review (fits my workflow / change requests with "because" / where I'd leave the tool / core value touched / no basis), and product defects separately. Each role runs as often as configured (default 2, independently); findings present in all runs are marked **stable**. If a previous walkthrough of the same flow exists, the review lists what is **resolved**, **still open**, and **new**, which shows whether a release fixed what the avatars complained about. The main session saves it as `results/walkthroughs/<date>-<role>-<slug>/review.md` (template `templates/walkthrough.md`).
3. **Evidence rule:** walkthrough reviews are avatar statements. Change requests become hypotheses (after confirmation) and are tested in the next interviews. Product defects go to the team's issue tracker.

**Isolation:** the `persona-tester` has only Bash, and the guard hook restricts it to single `playwright-cli` commands: no other shell commands, no local file URLs, uploads only from `demo/data/`, screenshots only into `results/walkthroughs/`. It receives only its own role's login in the prompt.

**Command line:** for flows with `Interface: cli` (a CLI with configuration files, an admin CLI, API calls) the walkthrough uses `persona-cli-tester` instead. The guard hook lets it run only the product's programs named in `demo/accounts.md` (as `cd <work folder> && <program> …`) and `curl` against the URLs named there, and read and write only its work folder under `demo/work/`, which holds a fresh copy of the demo files per run. Steps of other roles (e.g. an approval) run as hand-overs: a separate avatar per segment in the same work folder. After each run the main session runs the flow's "Checks" against the resulting state (exact / differs / not possible), modeled on the reconciliation through read use cases in the auftragsbutler simulation; a check that differs while the avatar reported success is a product defect.

### 9.5 The learning loop

Four mechanisms keep the avatars learning with every interview round instead of only when a signal reaches the threshold:

1. **Capture – `/new-interview`:** raw notes go to `private/`; the command pseudonymizes them (mapping in `private/pseudonyms.md`, never versioned), asks for missing metadata, and writes the interview file with the next ID. This is where real names would otherwise leak into the repo.
2. **Consolidate – `/consolidate-signals`:** the analysts match signals by judgment and sometimes split one problem into several signals (e.g. three companies naming three different approvers). The command proposes merges; after confirmation the lowest ID keeps all evidence and the union of companies, the others get status `merged`.
3. **Refresh – `/profile-refresh`:** after a round, a refresh decision brings findings from 1–2 companies into the profiles as E2 (additions, raises from E0/E1, open contradictions, confirmed critical assumptions). It never refutes or rewrites and never goes beyond E2 – that stays with signal decisions and the threshold.
4. **Ask next – `/next-interview-guide`:** builds the next guide per role, prioritized: untested critical assumptions, near-threshold signals (1–2 companies), open contradictions, open hypotheses, "no basis" answers. Questions ask about past behavior, never about wishes.

**Critical assumptions tested** (profile header) measures progress where it matters: the statements most product decisions depend on. `/status` shows it per role, and every avatar result carries it in its confidence banner.

**Features:** there is no feature backlog in this repo. Decisions and flows link to tickets in the team's issue tracker (`Issues:` field).

### 9.6 Hand-off to development

The research folder ends where development begins. In an AI-native development workflow, each change starts as a committed `intent.md` (then `spec.md`, `plan.md`, PR). Such intents usually capture the originator's opinion; `/customer-avatars:handoff DEC-xxx [target]` replaces that with evidence:

- Only **accepted** decisions with an impact on features or flows are handed off.
- The change intent (template `change-intent.md`) contains the problem in the customers' words with verbatim quotes and sources, the proposed outcome (not a solution), affected roles with evidence levels, an evidence-strength line (maturity and critical assumptions tested), the core value to protect, customer solution proposals as inspiration only, rejected options, and open questions.
- It is written to `handoffs/DEC-xxx-intent.md` or into the product repository, and linked from the decision's `Issues` field.

The research folder's own product description is therefore called `product-intent.md`, leaving `intent.md` to the change intents.

### 9.7 Enforced gates and local checks

"Skills advise, hooks enforce": everything that must always hold is backed by the guard hook, not only by instructions.

- **Decision gate:** no Claude session – the main session included – may set a decision to `accepted`, `watch`, or `rejected`, or change one that is set (Edit, Write, or shell). A team member edits `decisions/DEC-xxx.md` directly. Claude creates decisions with `Decision: open` and may update other fields, e.g. `Applied`.
- **Profiles:** only `persona-bootstrapper` and the main session inside `apply-decision`/`add-role` write to `personas/`.
- **Agent isolation:** `persona` has no tool access; `persona-tester` and `demo-data-generator` are limited to single `playwright-cli` commands; `persona-cli-tester` to the product's programs and `curl` named in `demo/accounts.md`, in its own work folder.

The plugin checks itself locally, without CI (repository `mind-vm/customer-avatars`): `scripts/check.sh` validates the manifests and runs the hook unit tests (`tests/guard.test.sh`); with `--evals` it also runs the eval suite in `plugins/customer-avatars/evals/` (company counting, "no basis", decision gate, refused profile edit, hand-off). `make ci` runs the fast checks; the evals (`make evals`) are run by hand.

---

## 10. Interview Guides

Store these as files under `guides/`.

### 10.1 Discovery interview (before launch)

Ground rule: ask about the past and concrete behavior, not opinions about the future or feature wishes.

1. "Tell me about the last time you did [task], from start to finish."
2. "What was the most time-consuming or annoying part?"
3. "What have you already tried to improve it?"
4. "Who else is involved? Who has to approve, who receives the result?"
5. "What are you measured on in your role?"
6. Targeted test questions on critical assumptions and open hypotheses.

### 10.2 Delta interview (after launch)

1. **Opening (concrete episode):** "Think of the last time you did [task] with our tool. What went well, and where did it get stuck?"
2. **Current workflow without reference to the tool:** "Describe your workflow for [task], from the moment it lands on your desk until it's done." The interviewer notes every moment the tool is left.
3. **Direct delta question:** "Where does our tool not fit this workflow? Where do you have to adapt to the tool instead of the other way around?"
4. **Cross-check:** Bring up jumps from step 2 that weren't mentioned in step 3: "You mentioned that you [workaround]. Why?"
5. **Changes:** "Has anything changed on your side since our last conversation, such as team, tools, or policies?"

Duration: 20–30 minutes.

### 10.3 Schedule after launch

| When | Focus |
|---|---|
| 2 weeks after start | Onboarding: Where did getting started get stuck, what was missing for the first success? |
| 90 days after start | Habit: workflow and workarounds |
| Quarterly | Changes on the customer's side |
| On cancellation, downgrade, sharply declining usage | Immediately, type "churn" |

---

## 11. Contents of `CLAUDE.md` and the Guard Hook

`CLAUDE.md` must contain:

1. A short description of the system (section 1).
2. The core principles (section 2) verbatim.
3. The evidence level table (section 3).
4. The ID scheme (section 5).
5. Configuration:

```
## Configuration
- Decision-readiness threshold: 3 independent companies
- Repeated runs for /ask: 2
- Repeated runs for /panel: 1
- Repeated runs for /walkthrough: 2
- Calibration period after release: 90 days
```

6. A list of which agent may write which files:

| Agent/command | May write |
|---|---|
| `persona` | nothing (has no tools) |
| `persona-bootstrapper` | `personas/`, `research/`, `guides/` (only phase 1 and `/add-role`) |
| `interview-analyst`, `delta-analyst` | `signals/`, interview frontmatter |
| `decision-preparer` | new files in `decisions/` (status `open`) |
| `calibrator` | `forecasts/` |
| `/apply-decision` | `personas/`, `decisions/` ("Applied" field), `signals/` (status and decision reference) – only after confirmation |
| `/consolidate-signals` | `signals/` (merges) – only after confirmation |
| `/new-interview` | `interviews/`, `private/pseudonyms.md` |
| `/next-interview-guide` | `guides/`, `hypotheses/` (status field) |
| `/calibrate` | `signals/` (calibration signals) – only after confirmation |
| `/ask`, `/panel`, `/forecast` | `results/`, `forecasts/`, `hypotheses/` (only after confirmation) |
| `persona-tester` | only screenshots in `results/walkthroughs/` (via `playwright-cli`) |
| `persona-cli-tester` | only its work folder under `demo/work/` |
| `demo-data-generator` | `demo/data/` |
| `/demo-setup` | `demo/accounts.md` (credentials from the user only), `demo/data/manifest.md` |
| `/walkthrough` | `results/walkthroughs/`, `hypotheses/` (only after confirmation) |

**Guard hook:** `.claude/hooks/guard-personas.sh`, registered in `.claude/settings.json` as a `PreToolUse` hook on all tools. It blocks every tool call from the `persona` agent and every write to `personas/` that comes from a subagent other than `persona-bootstrapper`. Subagents are identified by the `agent_id` and `agent_type` fields of the hook input. Writes from the main session are allowed (by rule, the main session changes profiles only in `/apply-decision` and `/add-role`). Check the current hook documentation for which input field identifies the calling subagent. Write the script in POSIX shell without external tools such as `jq`. The rest of the permissions table is enforced by the agents' prompts and tool lists.

---

## 12. Build Order and Acceptance Criteria

Build step by step. Check the criteria after each step before continuing.

**Step 1: Scaffold**
- Folder structure from section 5 created.
- `CLAUDE.md` per section 11, `README.md` with a short guide for the team (phases, commands, rules in plain language).
- All templates under `templates/`, all guides under `guides/`, empty folders `signals/`, `decisions/`, `hypotheses/`.
- Guard hook and `.claude/settings.json`.
- ✅ Every template from section 6 exists and is complete.

**Step 2: Persona agent and avatar interviews**
- `persona` agent and commands `/ask`, `/panel`, `/status`.
- A handwritten test profile under `personas/` (moved to `examples/` in step 6).
- ✅ `/ask` returns an answer with evidence tags and the summary block.
- ✅ The persona says "no basis" for a question outside its profile.
- ✅ The persona agent cannot read or write any files.
- ✅ `/panel` calls several roles independently and shows conflicts.

**Step 3: Cold start**
- `persona-bootstrapper`, `/bootstrap`, `/add-role`.
- ✅ Test with the following sample intent: "Tool for mid-sized companies (50–500 employees) in Germany that covers business travel from booking to expense reporting." Expected: a role register with at least user, buyer, and approver roles; profiles with only E0/E1 tags; E1 statements with real URLs; a list of critical assumptions.
- ✅ `/bootstrap` stops after the role register and creates profiles only after confirmation.

**Step 4: Discovery loop**
- `interview-analyst`, `decision-preparer`, `/analyze-interview`, `/decision-proposal`, `/apply-decision`.
- ✅ Test with three made-up interviews from three companies naming the same problem, plus a fourth interview from a company that has already been counted. Expected: the signal counts 3 companies (not 4) and is decision-ready.
- ✅ Solution proposals and problems are kept separate.
- ✅ Profiles stay unchanged until `/apply-decision` runs with an accepted decision.
- ✅ A rejected decision changes no profile but sets the signal to `decided`.
- ✅ The guard hook blocks a write to `personas/` from the `interview-analyst`.

**Step 5: Post-launch**
- `delta-analyst`, `calibrator`, `/analyze-delta`, `/forecast`, `/calibrate`.
- ✅ Test with a made-up delta interview containing one workaround raised unprompted and one only uncovered in the cross-check. Expected: both captured, correctly marked as unprompted/prompted, core value as its own signal.
- ✅ `/calibrate` enters calibration signals only after confirmation.

**Step 6: Cleanup**
- Move test data to `examples/` and link it from the README.
- ✅ `/status` runs on an empty repo without errors.

The building agent runs the acceptance tests in steps 2–5 itself (e.g. headless via `claude -p`), including the live web research in step 3.

---

## 13. Data Protection

Interviews contain personal data. Therefore:

- Pseudonymize companies and people in all files (`COMPANY-A`, no real names). The mapping table is kept outside the repo.
- The README points out that consent to recording and AI-assisted analysis must be obtained before interviews.
- `.gitignore` contains a folder `private/` for raw data that should not be versioned.

---

## 14. Deliberately Out of Scope

- No custom web app or UI; operated exclusively through Claude Code.
- No automatic connection to analytics tools; usage data is stored as summarized Markdown files.
- No automatic transcription of interviews.
- No automatic derivation of features from signals; features come from team decisions.

These can be added later, once the process works in practice.

---

## 15. Plugin for Claude Code and Claude Cowork (implemented)

The system was built first as a project-local `.claude/` setup (sections 5–12) and then packaged as a plugin, so the logic is shared across products and the same research folder works in Claude Code and Cowork.

### 15.1 Structure

```
customer-avatars/
├── .claude-plugin/marketplace.json # Marketplace "mind-vm"
└── plugins/customer-avatars/
    ├── .claude-plugin/plugin.json
    ├── agents/                     # The nine subagents (called customer-avatars:<name>)
    ├── skills/                     # One skill per command (/customer-avatars:<name>),
    │   ├── rules/SKILL.md          # plus "rules": principles, evidence levels, IDs,
    │   └── init/SKILL.md           # write permissions; "init" creates a research folder
    ├── hooks/                      # hooks.json + guard.sh
    ├── templates/                  # All templates from section 6
    └── guides/                     # Standard interview guides from section 10

<product>-research/                 # Research folder per product (data only)
├── configuration.md                # Marker line, threshold, repeated runs, calibration period
├── product-intent.md
└── personas/, interviews/, signals/, decisions/, hypotheses/, …   # as in section 5
```

- **Rules:** a plugin can't ship a `CLAUDE.md`, so the rules live in the `rules` skill. Every skill and agent reads it first via `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md`.
- **Configuration** moved from `CLAUDE.md` to `configuration.md` in the research folder, because it can differ per product. Its first line `<!-- customer-avatars research folder -->` marks the folder; skills refuse to run without it and suggest `/customer-avatars:init`.
- **Guard hook:** plugin hooks run in every project where the plugin is enabled. The hook therefore only acts on the plugin's own agents (`agent_type` prefixed `customer-avatars:`) and, for writes to `personas/` by any other subagent, only inside a marked research folder.
- **History without Git:** if the research folder isn't a Git repository (e.g. in Cowork), `apply-decision` copies the old profile to `personas/archive/<role>-v<n>.md` before changing it.

### 15.2 Cowork

According to the plugin documentation, Cowork supports skills, commands, agents, hooks, and local tools (Bash), and enforces subagent tool restrictions. **This has not been verified in Cowork yet** and remains the must-have check before the team uses Cowork: install the plugin in Cowork, run `/customer-avatars:ask`, and confirm that the persona agent's file access is blocked (the answer must not quote anything that isn't in the profile, and a hook test like in section 12 must be blocked).

### 15.3 Optional connectors in Cowork

Only add these if the team actually needs them:

- **Google Drive:** Read interview transcripts directly from a designated Drive folder instead of storing them manually.
- **Slack:** Post panel summaries and new decision-ready signals to a designated channel. Post only after user confirmation.

Pseudonymization (section 13) also applies to data from connectors: real names are replaced on import.

### 15.4 Acceptance criteria

- ✅ The plugin and the marketplace pass `claude plugin validate --strict`.
- ✅ `/customer-avatars:init` creates a research folder; skills work there when the plugin is loaded with `--plugin-dir` (init, analyze-interview, ask, status tested headless).
- ✅ The guard hook blocks the plugin's persona agent and writes to `personas/` by the plugin's analysts, and leaves other projects and other plugins' agents alone (hook unit tests).
- ⬜ The plugin installs in Cowork and the persona agent can't access files there.
- ⬜ Two research folders for two products work with the same plugin without affecting each other.
