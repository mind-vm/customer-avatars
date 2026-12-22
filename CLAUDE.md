# customer-avatars – the plugin

This repository is the `customer-avatars` Claude Code / Cowork plugin; the `mind-vm` marketplace that lists it is `.claude-plugin/marketplace.json`. Checks: `make ci` (fast), `make evals` (runs Claude). License: MIT. It holds no product research data; each product has its own research folder created with `/customer-avatars:init`.

- `plugins/customer-avatars/` – the plugin. `skills/rules/SKILL.md` holds the rules every skill and agent reads first. One skill per command; agents in `agents/`; `hooks/guard.sh` enforces agent isolation and the decision gate; `docs/` is the user guide (read by the `help` skill).
- `docs/` – concept (background), [developing.md](docs/developing.md) (layout, local checks, releasing), migrating.md.
- `examples/` – outputs of the acceptance tests (made-up data). Examples 2–6 predate the plugin and the one-file-per-record layout.

## Conventions

- All plugin text is English. Skills refer to plugin files as `${CLAUDE_PLUGIN_ROOT}/…`, to project files by plain relative paths.
- Plugin agents are called `customer-avatars:<name>`; the guard hook matches that prefix. Hook rules for non-plugin agents and the main session apply only inside a research folder.
- When behavior changes, update in the same commit: the skill, the user guide in `plugins/customer-avatars/docs/`, the concept if a principle changes, and an eval case or hook test.
- Bump `version` in `plugins/customer-avatars/.claude-plugin/plugin.json` for every change users should get.

## Checks

`make customer-avatars-ci` (fast; `make ci` runs it when this folder or the marketplace changed) and `make customer-avatars-evals` (with the eval suite, by hand); details in [docs/developing.md](docs/developing.md).
