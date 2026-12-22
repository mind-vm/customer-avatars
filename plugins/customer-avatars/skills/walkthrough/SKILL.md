---
name: walkthrough
description: An avatar uses the real product – in a browser with its demo account, on the command line with the product's own programs, or both in turn for flows with several segments – works through a flow or task with demo data, and reviews the fit with its workflow (repeated runs, checks of the resulting state, compared with the previous walkthrough)
argument-hint: <role | all> <flows/FLOW-xxx.md | task description>
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Run a product walkthrough. Arguments: $ARGUMENTS
The first word is the role (file name in personas/ without .md) or "all" (all
active roles); the rest is a flow file or a task description.

## Preparation (main session)
1. Read the task: the flow file's full text, or the task description. The
   flow's `Interface:` line says how it is walked: `browser` (default, also for
   a task description), `cli`, or `browser + cli`. A task description that is
   plainly about running commands counts as `cli` if demo/accounts.md has a
   "Command line" section; ask the user if unsure.
   **Segments:** a run is split into segments, each with one role, one
   interface and its steps. If the flow has a `Segments:` line, use it, e.g.
   `Segments: 1 department-head browser steps 1–2 | 2 ai-builder cli steps 3–5 | 3 ai-builder browser step 6`.
   Without it, split at every change of role in the order of the steps, using
   the flow's interface; a flow with `browser + cli` needs the `Segments:`
   line, ask the user to add it. A flow with one role and one interface is one
   segment. Segments of a run run strictly in order.
2. Read demo/accounts.md. If it's missing, stop and suggest
   `/customer-avatars:demo-setup`. Every role with a browser segment needs an account.
   For `cli` segments, the file needs a "Command line" section (Programs, Allowed URLs)
   and every role with a cli segment needs its variables in the table there; otherwise
   stop and suggest `/customer-avatars:demo-setup`. Check that each program
   runs (`<program> --version` or `--help`) and stop if one is missing.
3. Read demo/data/manifest.md and pick the files relevant to this role and task.
   If the task needs files that don't exist, stop and suggest `/customer-avatars:demo-setup`.
4. Read "Repeated runs for /walkthrough" from configuration.md (default 2).
5. Create the run folder results/walkthroughs/<YYYY-MM-DD>-<role>-<short-slug>/
   with one subfolder per run (run-1/, run-2/, …). For "all", one run folder per
   role.
6. Find the **previous walkthrough** for the same role and the same flow (or the
   same task slug) in results/walkthroughs/, if any.
7. **Only if a segment is `cli`:**
   - Make sure `.gitignore` of the research folder lists `demo/work/` (append
     it if missing): work folders may hold local state and are never versioned.
   - Create one work folder per run, `demo/work/<run folder name>/run-<n>/`,
     and copy the relevant demo files into it (files or whole folders from
     demo/data/, e.g. a configuration). Every run starts from the same copy.
   - A role in a segment needs its own variables in demo/accounts.md (cli) or
     its own account (browser); if one is missing, ask the user whether to
     skip that segment (the run then stops there) or to add it first.

## Run
8. **Run each segment with the tester for its interface**, per role × run,
   in the order of the segments. Runs of a flow that is browser-only and has one
   segment go **all in parallel and independently**, each with its own session
   (runs of the same role use the same demo account; if the product can't
   handle parallel sessions for one account, run them one after another). All
   other runs go **one after another** unless "Runs in parallel: yes" is set in
   demo/accounts.md, because runs usually change state that all of them share.
   Before each run, if "Reset before each run" names a command, run it in the
   main session (ask the user once per session before the first reset).
   Parts shared by both testers – each prompt contains only:
   - "Your persona profile:" + the full profile text
   - "Task:" + the task or full flow text; for a segment of a longer flow also
     "Your part: steps x–y"
   - "Your demo credentials:" **only this role's** (browser: username and
     password; cli: variables and values)
   - for every segment after the first: "Hand-over from <role>:" the previous
     segment's "Steps taken" (and "Files changed") of the **same run** – never
     its review, never other runs
   - "Hand-over values from <role>:" only if the previous segment listed
     "Hand-over values" (a key or code the screen showed once): name = value,
     marked secret. Keep them in the main session's memory only; never write
     them into a file or into the saved answers (store `NAME=…`).
     A value whose name is one of the cli "Environment variables" replaces that
     variable for this segment; otherwise the tester uses it where the flow
     needs it (curl header, form field).
   Never pass other roles' credentials, other runs, or earlier walkthroughs.
   **Browser segment** (`customer-avatars:persona-tester`), also:
   - "Environment:" base URL and login page from demo/accounts.md
   - "Your mailbox:" the "Mailbox" section of demo/accounts.md with this role's
     address filled into the search, if the section exists; otherwise "none"
   - "Demo files you may upload:" the relevant files as paths under demo/data/,
     each with its manifest description
   - "Browser session:" `wt-<role>-<run>`
   - "Screenshot folder:" the run's subfolder
   **Command-line segment** (`customer-avatars:persona-cli-tester`), also:
   - "Environment:" the allowed URLs and "What the URLs are" from the "Command
     line" section
   - "Programs you may run:" the programs from that section, plus curl
   - "Work folder:" the run's work folder as an absolute path, a listing of
     the files in it, and the demo files with their manifest descriptions
   The segments of a run share the work folder (cli) and the same accounts;
   a segment whose tester stopped before its last step ends the run there.
9. **Checks:** after each run, if the flow has a "Checks" section, run every
   check in the main session, with the credentials of the role that did the
   last segment (never show credential values in the record). A check's
   command is one of:
   - `cd <work folder> && [the role's variables] <program> …` – only programs
     from the "Command line" section;
   - `curl …` – read requests (GET/HEAD) only, only against the "Allowed URLs"
     of the "Command line" section or the Base URL of the "Environment"
     section; a bearer token or session the check needs comes from the role's
     variables;
   - `browser: <what to open and read>` – the main session opens it with
     `playwright-cli` in its own session `wt-check-<run>`, logged in as that
     role, and saves a screenshot into the run's subfolder.
   Anything else in a check: don't run it, mark it "not possible". Record each
   check as **exact** (as expected), **differs** (with the actual exit code,
   status or value) or **not possible** (with why). A check that differs
   although the tester reported the step as "worked" is a product defect
   candidate: the product said it was done, but the state says otherwise.
   A flow without a "Checks" section has none; propose some in the review if
   the avatar's steps leave state that can be read.
10. If a tester reports it was blocked by login problems (wrong password, 2FA,
   captcha, a rejected token), an unreachable environment, or a missing
   program, record it as an issue (kind environment, or product defect if
   sign-up/login itself is broken), stop, and tell the user.

## After the run
11. Compare the runs of each role: change requests, "leave the tool" points, and
   defects found in **all** runs are **stable**; the rest are **unstable** (mark
   them, don't drop them). The same goes for checks that differ.
12. If there is a previous walkthrough, compare with it: which change requests and
    defects are **resolved**, which are **still open**, and what is **new**.
    For defects, use the issues whose Source is a walkthrough of the same role and
    flow: first refresh their GitHub state as in `/customer-avatars:issue sync`.
    - not seen in any run → resolved; an issue with status "fixed" becomes
      "verified". If it is still open on GitHub, say so and offer to close it
      with a comment (only after confirmation).
    - seen again → still open ("Last seen", History); if it was "fixed", it goes
      back to "filed" with "seen again after fix", and offer a GitHub comment.
13. Save <run folder>/review.md from ${CLAUDE_PLUGIN_ROOT}/templates/walkthrough.md: the confidence
    banner from configuration.md, header (date, environment, profile version, account
    username – never the password – demo files used, previous walkthrough), the
    merged review with stable/unstable marks, the comparison with the previous
    walkthrough, the checks, and each run's full answer under "Run
    details" (each segment's answer, headed with its role and interface, hand-over values replaced by `NAME=…`). For cli,
    copy the files the testers list under "Files changed" from the work folder
    to `<run folder>/run-<n>/files/`, but only after checking that none of them
    contains a credential value from demo/accounts.md.
14. Show the user the banner first, then:
    - **Fits the workflow**, **change requests** (with the "because"), **where the
      avatar would leave the tool**, **core value touched** – stable ones first
    - **Issues found** (product defects) separately
    - **Checks**: which differ, and whether the avatar noticed
    - **Compared with the previous walkthrough** (resolved / still open / new)
    - for "all": consensus and conflicts between roles, as in /panel
15. Propose hypotheses from the stable change requests and "leave the tool" points
    (${CLAUDE_PLUGIN_ROOT}/templates/hypothesis.md, source = the review file). Create files in
    hypotheses/ only after the user confirms. Walkthrough findings are avatar
    statements: they never go into signals/.
16. Record every defect from "Issues found" and everything from "Issues
    encountered" as issues, following "Recording issues" in the rules: stable and
    unstable ones (Stable: yes/no), Source = `<review file>#<n>`, screenshots as
    evidence (for cli: the command and its output, without credential values or hand-over values).
    A check that differs while the avatar reported "worked" is a defect too. Add the ISS ID to the defect table in review.md. Then report and
    offer filing as the rules say.
