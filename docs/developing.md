# Developing the plugin

## Layout

- `plugins/customer-avatars/skills/<name>/SKILL.md` – one skill per command. Every skill (except `init`, `rules`, `help`) starts by reading the `rules` skill and checking for the research-folder marker.
- `plugins/customer-avatars/skills/rules/SKILL.md` – the shared rules (principles, evidence levels, IDs, write permissions). Plugins can't ship a `CLAUDE.md`, so this is where the rules live.
- `plugins/customer-avatars/agents/` – nine subagents, called `customer-avatars:<name>`.
- `plugins/customer-avatars/hooks/guard.sh` – the guard hook: persona isolation, browser-only agents, the command-line tester, `personas/` write protection, and the decision gate. It runs in every project where the plugin is enabled, so rules for non-plugin agents apply only inside a research folder (`configuration.md` starting with `<!-- customer-avatars research folder -->`).
- `plugins/customer-avatars/templates/`, `guides/` – shipped with the plugin; skills refer to them as `${CLAUDE_PLUGIN_ROOT}/…`.
- `plugins/customer-avatars/docs/` – the user guide. The `help` skill reads it, so it has to live inside the plugin. Keep it in sync when behavior changes.
- `.claude-plugin/marketplace.json` – the `mind-vm` marketplace, pointing at `./plugins/customer-avatars`.

## Checks

```
make ci                 # strict manifest validation + guard hook unit tests
make evals              # plus the eval suite (runs Claude; minutes, a few dollars)
```

`make ci` never runs the evals: run them yourself when skills, agents, hooks, templates, or evals changed.

- **Hook changes:** add cases to `tests/guard.test.sh` (sample PreToolUse JSON on stdin; exit 2 = blocked).
- **Behavior changes:** add or adjust a case in `plugins/customer-avatars/evals/`. Fixtures live in `evals/_fixtures/` and are seeded by each case's `setup.sh`.
- **Exploratory runs:** in a throwaway research folder,
  `claude -p "/customer-avatars:<skill> …" --plugin-dir <repo>/plugins/customer-avatars --permission-mode acceptEdits`

## Releasing

1. Bump `version` in `plugins/customer-avatars/.claude-plugin/plugin.json`.
2. Merge to `main` and tag the release (`git tag v<version>`).
3. Users run `/plugin update customer-avatars`.
