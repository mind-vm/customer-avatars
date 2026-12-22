---
name: apply-decision
description: The only way to change persona profiles – applies a decided DEC (signal or refresh) after showing a diff and getting confirmation
argument-hint: <DEC-xxx>
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Apply a decision. Arguments: $ARGUMENTS

1. Read decisions/DEC-xxx.md. Refuse if:
   - it doesn't exist,
   - "Applied" is already "yes",
   - "Decision" is "open" ("The team has to decide first."),
   - "Rationale" or "Decided by" is empty.
2. Read the trigger (signal(s) or interviews) and the affected profiles.

**If the decision is "rejected":** change no profile. For a signal decision, show
the planned edits (signal: status → decided, "Decision: DEC-xxx", History line;
decision: "Applied: yes (<date>)") and apply them after confirmation. For a
refresh decision, only set "Applied: yes (<date>)".

**If the decision is "watch":** change no profile. For a signal decision, set
"Decision: DEC-xxx" on the signal (status stays as it is, or goes back to "open"
if it was decision-ready) and add a History line; set "Applied: yes (<date>)".
All after confirmation.

**If the decision is "accepted":**
3. Derive the concrete profile edits from "Impact on profiles" and check them
   against the evidence rules:
   - **Type signal:** raise evidence levels only as far as the signal supports
     (E2: 1–2 companies; E3: 3+ companies; E4: observed behavior from 3+
     companies); add statements; move refuted statements to "Refuted" with
     "| refuted by DEC-xxx" (never delete); resolve "Contradictions (open)" the
     decision settles; set critical assumptions to "confirmed (DEC-xxx)" or
     "refuted (DEC-xxx)"; role changes also go to personas/roles.md and its
     "Change history".
   - **Type refresh:** only additions as E2, raises of E0/E1 to E2, new entries
     under "Contradictions (open)", and critical assumptions set to "confirmed".
     If "Impact on profiles" contains anything else (refuting, rewriting, E3+),
     refuse that part and explain that it needs a signal decision.
   - If the decision is "apply partially", apply only the items the rationale
     names.
4. Show the user a **diff** of every file you'll change (before/after lines),
   including the header update: Version +1, As of: today, Last decision: DEC-xxx,
   recomputed Maturity (share of evidence tags E2–E4 among all tags, excluding
   "Refuted") and Critical assumptions tested (confirmed + refuted of all listed).
5. **Stop and wait for confirmation.** Apply nothing before the user says yes.
6. After confirmation: if the research folder is not a Git repository, first copy
   each profile you're about to change to `personas/archive/<role>-v<old
   version>.md`. Then apply the profile edits; for a signal decision set the
   triggering signal(s) to status "decided" with "Decision: DEC-xxx" and a
   History line; set "Applied: yes (<date>)" in the decision.
7. Report what changed. Suggest re-testing affected flows with `/customer-avatars:panel` or
   `/customer-avatars:walkthrough`, and, if "Impact on features/flows" is not empty, creating
   tickets in the team's issue tracker and adding their links under "Issues" in
   the decision.
