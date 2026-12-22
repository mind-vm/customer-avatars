---
name: demo-setup
description: Prepare walkthroughs – check demo accounts per role, ask for missing ones, collect or generate synthetic demo data
argument-hint: [roles: role-a, role-b] [flows: FLOW-001, FLOW-002]
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Prepare the demo environment for `/customer-avatars:walkthrough`. Arguments: $ARGUMENTS

## 1. Demo accounts
1. Read demo/accounts.md. If it doesn't exist, create it from
   ${CLAUDE_PLUGIN_ROOT}/templates/demo-accounts.md and ask the user for: base URL, login page, login
   method, and one demo account per role.
2. Determine the roles: those named after "roles:", otherwise all active roles in
   personas/roles.md.
3. List which roles have an account and which don't. **Ask the user** for the
   missing ones (username, password, demo company, permissions). Write the
   answers into demo/accounts.md. Never invent credentials.
   Ask once whether the demo environment has a mailbox in a browser where mail
   to the demo accounts can be read (a mail catcher such as Mailpit), and fill
   the "Mailbox" section, or leave it out.
4. If any of the named flows has `Interface: cli`, fill the "Command line"
   section from the template: ask the user for the programs (the product's
   own CLI programs, e.g. `lz`), the URLs the avatars may call with curl, the
   names of the environment variables, and per role their demo values (e.g. a
   token of a demo account), whether runs may go in parallel, and a reset
   command if there is one. Never invent tokens. Keep the labels as in the
   template: the guard hook reads them.
5. If the login method is SSO or 2FA, tell the user that an automated login
   probably won't work and ask how they want to handle it (e.g. a demo account
   without 2FA).
6. Remind the user once: demo accounts only, never real customer logins or
   production tokens; demo/accounts.md is ignored by Git.

## 2. Demo data
1. Determine what the walkthroughs will need: read the named flows (or all files
   in flows/) and, per role, "Jobs to be done" and "Typical industry flows". List
   every document or file a role would upload or work with (e.g. hotel invoice,
   train ticket, restaurant receipt photo, mileage log), plus useful edge cases
   (missing VAT ID, foreign currency, blurry photo). For cli flows these are
   the files the role starts with, e.g. a configuration folder (a starting
   state, one with drift); list a folder as one entry in the manifest.
2. Read demo/data/manifest.md (create it from ${CLAUDE_PLUGIN_ROOT}/templates/demo-data-manifest.md if
   missing) and compare: what's already there, what's missing.
3. Show the user the list of missing files and **ask**: will you provide them
   (put them into demo/data/ and tell me), or should I generate synthetic ones?
   The user may also choose per file.
4. For files to generate, call the `customer-avatars:demo-data-generator` subagent with the list
   (name, kind, role, flow/job, description, edge cases) and a session name like
   `gen-<date>`.
5. Update demo/data/manifest.md with every file (provided by the team or
   synthetic).

## 3. Check
- Confirm that `playwright-cli` is available (`playwright-cli --version`), and
  for cli flows that each program in "Command line" runs (`<program> --version`
  or `--help`).
- Optionally, if the user agrees, do a quick login check per account in the main
  session with playwright-cli (open login page, log in, snapshot, close) and
  report which accounts work.

Record whatever went wrong on the way as issues, following "Recording issues" in
the rules: a login or sign-up that fails (product defect, e.g. a verification
mail that never arrives), an environment that isn't reachable or misconfigured
(environment), demo data the product rejects or that is outdated, e.g. dates in
the past (demo data), and the generator's "Issues encountered".

Finish with a readiness table: role | account (or cli variables) | login checked | demo files available,
the issues list, and suggest `/customer-avatars:walkthrough <role> <FLOW-xxx>`.
