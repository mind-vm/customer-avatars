---
name: help
description: Answer "how do I …" and "what does … mean" questions about the customer-avatars plugin – setting up research, interview rounds, evidence levels, deciding and applying decisions, walkthroughs, commands, data protection – from the plugin's user guide, and point to the next command. Use when someone asks how to use customer avatars, what a command or evidence level does, or what to do next.
argument-hint: [question]
---

Answer a question about using the customer-avatars plugin. Question: $ARGUMENTS

This skill only reads; it never changes files.

1. Read `${CLAUDE_PLUGIN_ROOT}/docs/README.md` (the guide's index) and then the
   guide pages that match the question:
   - setting up, first steps, bootstrap, asking avatars → `getting-started.md`
   - interviews, rounds, analyzing, refresh, post-launch, forecasts → `rounds.md`
   - evidence levels, maturity, signals, deciding, applying, hypotheses → `evidence-and-decisions.md`
   - trying the product, demo accounts, demo data, browser → `walkthroughs.md`
   - something broken, defects, GitHub issues, filing, the product repository → `issues.md`
   - a specific command or folder → `commands.md`
   - consent, pseudonyms, real names, sharing → `data-protection.md`
   All pages are in `${CLAUDE_PLUGIN_ROOT}/docs/`. For rule details not covered
   there, read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md`.
2. If no question was given, give a five-line orientation (what the plugin does,
   how to start, `/customer-avatars:status` for next steps) and list the guide
   pages.
3. If the current folder is a research folder (`configuration.md` with the line
   "customer-avatars research folder"), make the answer concrete: look at the
   relevant files (e.g. which decisions are open, which roles exist) and use real
   IDs and role names in the example commands. Don't run other skills.
4. Answer briefly and practically:
   - the steps or the command(s), exactly as the user would type them
     (`/customer-avatars:<name> …`)
   - for deciding: show the exact lines to edit in `decisions/DEC-xxx.md`, and
     say that Claude is blocked from setting a decision – the person does it
   - one line on why, if the rule behind it isn't obvious (e.g. the 3-company
     threshold)
   - the guide page to read for more
5. If the guide doesn't answer the question, say so plainly instead of guessing.
