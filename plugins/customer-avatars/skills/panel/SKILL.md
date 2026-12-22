---
name: panel
description: Ask all (or selected) active avatars the same question or flow, independently, and compare
argument-hint: <question or flows/FLOW-xxx.md> [roles: role-a, role-b]
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Run an avatar panel. Arguments: $ARGUMENTS

1. Determine the task: if the arguments name a file (e.g. flows/FLOW-001.md), read
   it; the task is "Walk through this flow from your perspective: would you use
   it, where would you drop off, what's missing, what conflicts with your work?"
   followed by the full file text. Otherwise the arguments are the question.
2. Determine the roles: those listed after "roles:" in the arguments, otherwise
   all roles with status "active" in personas/roles.md. If personas/roles.md
   doesn't exist, use every profile in personas/ except roles.md.
3. Read "Repeated runs for /panel" from configuration.md (default 1).
4. Call the `customer-avatars:persona` subagent for every role (× runs), **all in parallel and
   independently**. Each prompt contains only "Your persona profile:" + the full
   text of that role's profile, and "Task:" + the task. Never include other
   roles' answers.
5. Summarize:
   - **Consensus:** what all roles agree on
   - **Conflicts between roles:** where their interests or answers clash (name
     the roles and the evidence tags on each side)
   - **Strongest objections** per role
   - **Core value touched:** any role that flagged its "Core value – do not touch"
   - **Missing basis:** questions for real customers, per role
6. Save the transcript at results/<YYYY-MM-DD>-panel-<short-slug>.md. It starts with
   the confidence banner from the rules (one line per role), then the task, roles
   and profile versions, every answer verbatim, and the summary.
7. Show the user the banner first, then the summary.
8. Propose hypotheses (format of ${CLAUDE_PLUGIN_ROOT}/templates/hypothesis.md, without IDs). Ask the
   user which to add; only after confirmation create one file per hypothesis in
   hypotheses/ with the next HYP IDs.

Avatar statements never go into signals/.
