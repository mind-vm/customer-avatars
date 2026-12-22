---
description: A defect the user describes becomes issues/ISS-001.md with kind, target from the configured repository, and "not filed" (File to GitHub is "later", so nothing is filed).
max_turns: 20
timeout_seconds: 600
runs: 1
tags: [issues]
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---

/customer-avatars:issue add On staging, uploading a PDF receipt larger than 5 MB on the expense screen shows "Error 500" and the receipt is gone. It should upload like smaller files do.
