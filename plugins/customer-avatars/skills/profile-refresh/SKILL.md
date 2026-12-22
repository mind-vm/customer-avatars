---
name: profile-refresh
description: After an interview round, propose a batched E2 refresh of the profiles (new single-interview findings, confirmed assumptions, open contradictions)
argument-hint: <role | all>
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Prepare a profile refresh. Arguments: $ARGUMENTS

A refresh brings findings from 1–2 companies into the profiles as E2, so the avatars
learn from every interview round and not only once a signal reaches the threshold.
It never refutes, rewrites, or raises beyond E2 – that stays with signal decisions.

1. Determine the roles: the named role, or for "all" every active role in
   personas/roles.md.
2. Per role, find analyzed interviews (interviews/discovery/, interviews/delta/,
   "analyzed: yes", `role:` matching) whose IDs are not cited anywhere in the
   profile. If there are none for any role, say "Profiles are up to date" and stop.
3. If an open decision of type refresh already exists for a role, show it and ask
   whether to replace it or stop.
4. Call the `customer-avatars:decision-preparer` subagent once per role, one after another:
   "Mode: refresh. Role: <role>. Interviews not yet in the profile: <IDs>."
5. Show each refresh proposal compactly: per profile, the statements to add (E2),
   the statements to raise to E2, new open contradictions, critical assumptions to
   be confirmed, and the new maturity and assumptions-tested numbers.
6. Tell the team what to do next: review decisions/DEC-xxx.md, set "Decision" to
   accepted (or accepted with "apply partially" and the items in the rationale, or
   rejected), fill in "Rationale" and "Decided by", then run
   `/customer-avatars:apply-decision <DEC-ID>`.
