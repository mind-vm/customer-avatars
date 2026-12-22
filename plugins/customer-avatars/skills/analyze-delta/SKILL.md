---
name: analyze-delta
description: Analyze delta interviews, churn interviews, and usage data into signals/
argument-hint: <file | all>
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Analyze post-launch input. Arguments: $ARGUMENTS

1. Determine the files: the named file, or for "all" every file in
   interviews/delta/ and usage-data/ with "analyzed: no", sorted by date.
2. Check pseudonymization as in /analyze-interview.
3. Call the `customer-avatars:delta-analyst` subagent for each file **one after another**, never in
   parallel. Prompt: "Analyze <path>."
4. Show a combined summary, starting with **unprompted deltas** (workarounds found
   only in the cross-check), then prompted deltas, core value, churn reasons,
   behavior-vs-statement contradictions, critical assumptions touched, and
   decision-ready signals.
5. Next steps as in /analyze-interview (`/customer-avatars:decision-proposal`,
   `/customer-avatars:consolidate-signals`, `/customer-avatars:profile-refresh`).
