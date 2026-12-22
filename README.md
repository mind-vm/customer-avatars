# Customer Avatars

A Claude Code plugin (also for Claude Cowork) that lets a product team build **virtual customers from evidence** – and keeps them honest.

Instead of deciding from gut feeling ("we need feature X"), you question avatars of your customer roles, let them click through your product, and test what they say with real interviews. Every statement in an avatar carries its source, from `E0` (industry assumption) to `E4` (observed behavior), and avatars only change when your team decides so based on real customer evidence.

**What you get after the first hour:** a role register for your market, researched profiles for each role, a first interview guide, and avatars you can ask ("how do you split the week's work?") – each answer with a warning line showing how much of it is backed by real customers.

## Install

**Claude Code**
```
/plugin marketplace add mind-vm/customer-avatars
/plugin install customer-avatars@mind-vm
```
Then restart Claude Code or run `/reload-plugins`. The marketplace is `.claude-plugin/marketplace.json` at the root of this repository. From a checkout, `/plugin marketplace add <path-to-checkout>` works too. For [walkthroughs](plugins/customer-avatars/docs/walkthroughs.md) you also need `playwright-cli`.

**Claude Cowork:** Customize → Plugins → Add marketplace → `mind-vm/customer-avatars`, then install **Customer Avatars**. *Not verified yet in Cowork – check that the persona agent can't read files there before relying on it.*

**Updates:** `/plugin update customer-avatars`.

## Quick start

```
mkdir ~/dev/<product>-research && cd $_ && git init
claude
/customer-avatars:init <Product>
```

Fill in `product-intent.md`, then:

```
/customer-avatars:bootstrap          # role register (you confirm) → researched avatar profiles
/customer-avatars:ask <role> <question>
/customer-avatars:status             # what's open and what to do next
/customer-avatars:help <question>    # "how do I …"
```

## User guide

| | |
|---|---|
| [Getting started](plugins/customer-avatars/docs/getting-started.md) | The first hour, step by step |
| [Working in rounds](plugins/customer-avatars/docs/rounds.md) | Interviews, analysis, decisions – discovery and post-launch |
| [Evidence and decisions](plugins/customer-avatars/docs/evidence-and-decisions.md) | E0–E4, how profiles change, **how to decide** |
| [Walkthroughs](plugins/customer-avatars/docs/walkthroughs.md) | Avatars use your product in a browser |
| [Commands](plugins/customer-avatars/docs/commands.md) | All commands and the research folder layout |
| [Data protection](plugins/customer-avatars/docs/data-protection.md) | Consent, pseudonyms, what stays out of Git |

Worked examples from the acceptance tests are in [`examples/`](examples/README.md).

## This repository

| Path | Content |
|---|---|
| `.claude-plugin/marketplace.json` | The `mind-vm` marketplace |
| `plugins/customer-avatars/` | The plugin: `skills/` (one per command, plus `rules` and `help`), `agents/`, `hooks/`, `templates/`, `guides/`, `docs/` (the user guide), `evals/` |
| `docs/` | [Concept](docs/concept-customer-avatars.md) (background and design decisions), [developing the plugin](docs/developing.md), [migrating a pre-plugin setup](docs/migrating.md) |
| `scripts/`, `tests/` | Local checks: `make ci` |
| `examples/` | Outputs of the acceptance tests (made-up data) |

## License

[MIT](LICENSE)
