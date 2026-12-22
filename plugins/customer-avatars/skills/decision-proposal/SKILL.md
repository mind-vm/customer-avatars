---
name: decision-proposal
description: Prepare decision proposals for decision-ready signals (the team decides)
argument-hint: <SIG-xxx | all>
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Prepare decision proposals. Arguments: $ARGUMENTS

1. Determine the signals: the named SIG ID, or for "all" every file in signals/
   with status "decision-ready" and no decision reference yet.
2. For a named signal that is not decision-ready, warn and ask whether to prepare
   a proposal anyway (e.g. a strong contradiction below the threshold).
3. Call the `customer-avatars:decision-preparer` subagent for each signal **one after another**.
   Prompt: "Mode: signal. Prepare a decision proposal for <SIG-ID>."
4. Show each proposal briefly (problem, options, recommended option, critical
   assumptions and core value touched) and tell the team what to do next: edit
   decisions/DEC-xxx.md – set "Decision" to accepted, watch, or rejected, fill in
   "Rationale" and "Decided by", adjust "Impact on profiles" to the chosen option
   – then run `/customer-avatars:apply-decision <DEC-ID>`.
