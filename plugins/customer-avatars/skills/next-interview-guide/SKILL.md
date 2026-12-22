---
name: next-interview-guide
description: Build the next interview guide per role from untested critical assumptions, open hypotheses, near-threshold signals, contradictions, and "no basis" answers
argument-hint: [discovery | delta] [roles: role-a, role-b] [minutes: 45]
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Build the next interview guide. Arguments: $ARGUMENTS
Defaults: discovery before launch (no delta interviews yet), delta after; all
active roles; 45 minutes for discovery, 30 for delta.

1. Collect, per role:
   - **Critical assumptions** with status open (from the profile), in the order
     listed there
   - **Open hypotheses** in hypotheses/ for this role (with their test question)
   - **Near-threshold signals**: open signals with 1–2 companies – one more
     company could make them decision-ready
   - **Contradictions (open)** in the profile
   - **"No basis" answers** from results/ (ask, panel, forecast, walkthrough)
     that are not yet covered by a hypothesis
   - **Open role questions** from personas/roles.md
2. Prioritize: critical assumptions first (the product depends on them), then
   near-threshold signals, contradictions, hypotheses, and the rest. Drop what
   doesn't fit the time budget (about 4–5 minutes per topic) and list it at the
   end as "next time".
3. Write every question the right way: about the past and concrete behavior
   ("Tell me about the last time you …"), never "Would you use …?" or "Do you
   want feature X?". Turn each hypothesis's test question into this form if
   needed. Never reveal the hypothesis to the interviewee.
4. Write guides/interview-round-<YYYY-MM-DD>-<discovery|delta>.md:
   - Header: date, type, roles, time budget, and a reminder about consent and
     pseudonymization
   - The fixed questions from ${CLAUDE_PLUGIN_ROOT}/guides/discovery-interview.md or
     ${CLAUDE_PLUGIN_ROOT}/guides/delta-interview.md
   - Per role: the prioritized questions, each with a short internal note in
     italics saying what it tests (e.g. "_tests critical assumption 2 / HYP-004 /
     SIG-007_")
   - "Next time" list
5. Set the status of every hypothesis included to
   "in interview guide (guides/<file>)".
6. Show the user a short overview: how many questions per role and what they test.
