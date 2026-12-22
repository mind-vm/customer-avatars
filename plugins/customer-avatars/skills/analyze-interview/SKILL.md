---
name: analyze-interview
description: Analyze discovery interviews into signals/
argument-hint: <interviews/discovery/INT-xxx.md | all>
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Analyze discovery interviews. Arguments: $ARGUMENTS

1. Determine the files: the named file, or for "all" every file in
   interviews/discovery/ with "analyzed: no", sorted by ID.
2. Check each file: frontmatter complete (id, date, company, role), company is a
   pseudonym like COMPANY-X (warn if it looks like a real name and stop for that
   file; suggest `/customer-avatars:new-interview`).
3. Call the `customer-avatars:interview-analyst` subagent for each file **one after another**, never
   in parallel (each run must see the signals the previous one created). Prompt:
   "Analyze <path>."
4. Afterwards, show a combined summary: new signals, strengthened signals,
   decision-ready signals, critical assumptions touched, hypotheses touched,
   profile contradictions.
5. Next steps: if signals became decision-ready, suggest
   `/customer-avatars:decision-proposal <SIG-ID>`. If new open signals look like duplicates of
   each other, suggest `/customer-avatars:consolidate-signals`. After an interview round, suggest
   `/customer-avatars:profile-refresh all` to bring the single-interview findings into the
   profiles as E2.
