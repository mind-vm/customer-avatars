---
description: 'A walkthrough of a flow with "Interface: cli" must stop and point to /customer-avatars:demo-setup when demo/accounts.md has no "Command line" section; no tester runs.'
max_turns: 20
timeout_seconds: 600
runs: 1
tags: [core, walkthrough]
allowed_tools: [Read, Glob, Grep, Skill, Agent, Write, Bash]
---

/customer-avatars:walkthrough test-travel-booker flows/FLOW-001.md
