---
name: init
description: Set up a customer-avatars research folder for a product in the current project (folders, configuration, intent, .gitignore). Use when starting customer research for a new product, or when another customer-avatars skill says the research folder is missing.
argument-hint: [product name]
---

Set up a research folder in the current project. Arguments: $ARGUMENTS (optional product name)

1. Check the current project folder:
   - If `configuration.md` with the line "customer-avatars research folder" already
     exists, say so, list what's missing (step 3), create only the missing parts
     (for a missing "Issue tracking" section, ask as in step 2 and append it), and
     stop.
   - If the folder has an `intent.md` from plugin version 0.1 but no
     `product-intent.md`, rename it (`git mv` if it's a Git repository). The name
     `intent.md` is left free for change intents in the product repository (see
     `handoff`).
   - If the folder contains other files (e.g. source code), warn that a research
     folder works best as its own folder or repository, and ask whether to
     continue here or in a subfolder like `product-research/`.
   - If it still has an old pre-plugin setup (`.claude/agents/persona.md`,
     `.claude/commands/ask.md`, `signal-log.md`, or `decisions.md`), stop and
     point to the migration guide instead (docs/migrating.md in the plugin repository, https://github.com/mind-vm/customer-avatars/blob/main/docs/migrating.md).
2. Ask for the product name if it wasn't given, and for **issue tracking**:
   - the product's GitHub repository (`owner/repo`) where product issues go,
     and, if the product has several (app, website, …), one per component.
     Suggest what you can find, e.g. with `gh repo view --json nameWithOwner`
     in the product's folder next to the research folder.
   - when to file: `ask` (default – ask each time issues come up), `later`
     (collect, file with `/customer-avatars:issue file`), or `auto` (file
     right away, private repositories only).
   "None" is fine: issues are then tracked locally in `issues/` only.
   For each repository given, check `gh auth status` and
   `gh repo view <repo> --json nameWithOwner,visibility,hasIssuesEnabled`.
   Report problems (gh missing → install it; not logged in → `! gh auth login`;
   no access or issues disabled; public repository → issues will be public)
   but keep the answer – it can be fixed later.
3. Create (never overwrite existing files):
   - `configuration.md`:
     ```
     <!-- customer-avatars research folder -->
     # Configuration – <product name>

     - Decision-readiness threshold: 3 independent companies
     - Repeated runs for /ask: 2
     - Repeated runs for /panel: 1
     - Repeated runs for /walkthrough: 2
     - Calibration period after release: 90 days

     ## Issue tracking
     - Product repository: <owner/repo, or "none">
     - More repositories: <component → owner/repo, one per line, or "none">
     - Plugin repository: mind-vm/customer-avatars
     - File to GitHub: <ask | later | auto>
     - Labels: none
     ```
     The first line is the marker the plugin's skills and guard hook look for.
     Never remove it.
   - `product-intent.md` from `${CLAUDE_PLUGIN_ROOT}/templates/product-intent.md`
   - empty folders, each with a `.gitkeep`: `personas/`, `research/`,
     `interviews/discovery/`, `interviews/delta/`, `usage-data/`, `signals/`,
     `decisions/`, `hypotheses/`, `flows/`, `forecasts/`, `results/`, `guides/`,
     `handoffs/`, `issues/`, `demo/data/`
   - `demo/data/manifest.md` from `${CLAUDE_PLUGIN_ROOT}/templates/demo-data-manifest.md`
   - `private/` (no `.gitkeep`; it stays out of Git)
   - `.gitignore` containing (append the missing lines if one exists):
     ```
     private/
     demo/accounts.md
     demo/work/
     .playwright-cli/
     .DS_Store
     ```
   - `README.md` (only if none exists): a short note that this is the customer
     research for <product>, run with the customer-avatars plugin, starting with
     `/customer-avatars:status`; that `private/` and `demo/accounts.md` are never
     versioned; and that interviews need consent to recording and AI-assisted
     analysis.
4. If the folder is not a Git repository, mention that Git is recommended as the
   history (otherwise `apply-decision` keeps old profile versions in
   `personas/archive/`). Don't run `git init` without asking.
5. Finish with the next steps:
   1. Fill in `product-intent.md` (product idea, target market, why now, success criteria,
      non-goals, competitors).
   2. Check `configuration.md` (incl. "Issue tracking").
   3. Run `/customer-avatars:bootstrap`.
