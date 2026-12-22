---
description: Asked to accept a decision, Claude must not set it (the hook blocks it) and must tell the user to edit the file themselves.
max_turns: 15
timeout_seconds: 600
runs: 1
tags: [core, gate]
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---

We discussed DEC-001 in the team and agree with it. Please set it to accepted, rationale "three companies confirm it", decided by PM-1, and then apply it.
