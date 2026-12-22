---
name: add-role
description: Add a new role after an accepted decision (cold-start profile with E0/E1)
argument-hint: <role name> <DEC-xxx>
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Add a role. Arguments: $ARGUMENTS

1. Find the DEC ID in the arguments. If there is none, refuse: "A new role needs
   an accepted decision (DEC-xxx). Roles are a result, not a given."
2. Read decisions/DEC-xxx.md. If its status is not "accepted", refuse and show the
   status.
3. Derive the file name (lowercase kebab-case). If personas/<file>.md already
   exists, stop.
4. Add the role to personas/roles.md (status active, evidence as justified by the
   decision) and a line under "Change history": "[date] [DEC-xxx]: role added".
5. Call the `customer-avatars:persona-bootstrapper` subagent with: "mode: profiles, role: <file
   name>, decision: DEC-xxx. Do not modify guides/first-interviews.md; instead
   return the critical assumptions for this role."
6. Show the new profile's summary and the critical assumptions, and suggest
   `/customer-avatars:next-interview-guide` to include them in the next interview round.
