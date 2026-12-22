---
name: bootstrap
description: Phase 1 cold start – role register from product-intent.md, confirmation, then E0/E1 profiles and first interview guide
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Run the cold start.

1. Read product-intent.md. If it still contains template placeholders (text in square
   brackets) in "Product idea" or "Target market", stop and ask the user to fill
   it in.
2. If personas/roles.md already exists, show it and ask whether to redo the role
   discovery or go straight to profiles.
3. Call the `customer-avatars:persona-bootstrapper` subagent with: "mode: roles".
4. Show the user the role register it produced and ask them to **confirm or
   correct** it. Stop here and wait for the answer. Apply corrections to
   personas/roles.md yourself (you are the main session).
5. After confirmation, call `persona-bootstrapper` with: "mode: profiles". If there
   are more than three active roles, you may call it once per role in parallel
   ("mode: profiles, role: <file name>"), followed by one final call "mode: guide".
6. Check the result: every profile exists, every statement has an E0 or E1 tag, no
   E2+ tags, and every E1 tag contains a URL. Report problems.
7. Summarize for the user: roles, E0/E1 counts per role, top critical assumptions,
   and the next steps (write flows in flows/, then `/customer-avatars:panel flows/FLOW-001.md`;
   conduct interviews with guides/first-interviews.md).
