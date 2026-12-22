# Migrating a pre-plugin setup

The first version of this system ran from a project's own `.claude/` folder. To move such a project to the plugin:

1. Install the plugin (see the README).
2. In the project, delete `.claude/agents/` (the eight agents), `.claude/commands/`, `.claude/hooks/guard-personas.sh`, and the hook entry in `.claude/settings.json`. Otherwise every agent and command exists twice.
3. Run `/customer-avatars:init` – it only adds what's missing (e.g. `configuration.md`) and renames `intent.md` to `product-intent.md`. Move the configuration values from `CLAUDE.md` into `configuration.md`, then delete the rules from `CLAUDE.md`.
4. If the project still has `signal-log.md`, `decisions.md`, or `hypotheses.md`: split each `## SIG-xxx` / `## DEC-xxx` / `## HYP-xxx` section into its own file in `signals/`, `decisions/`, `hypotheses/` (ask Claude to do it with the plugin's templates), then delete the old files.
5. Delete `templates/` and the standard guides (`discovery-interview.md`, `delta-interview.md`, `post-launch-schedule.md`); the plugin ships them. Keep generated guides in `guides/`.
6. Run `/customer-avatars:status` to check that everything is found.
