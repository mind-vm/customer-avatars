# Data protection

Interviews contain personal data. The plugin is built so that real names never end up in the versioned research folder – as long as you use it as intended.

## Before the interview

- **Get consent** to record the conversation and to analyze it with AI. Note it in your raw notes.
- Don't collect more than you need: role, company size, and industry are enough; you don't need contact details in the notes.

## After the interview

- Put raw notes, transcripts, and recordings into `private/` only. It's ignored by Git.
- Run `/customer-avatars:new-interview private/<file>`. It replaces companies with `COMPANY-A`, people with role labels or `PERSON-1`, removes emails, phone numbers, and addresses, and keeps the mapping in `private/pseudonyms.md`.
- Check the replacement list it shows you. Small details can still identify someone (a job title plus a city in a 20-person company); ask it to generalize them.
- Competitors and tools may stay by name – they're market facts, not personal data.

## Demo logins and data

- `demo/accounts.md` holds **demo** logins for walkthroughs only – never real customer accounts. It's ignored by Git.
- `demo/data/` holds demo or synthetic documents only – never real customer receipts or files.

## Sharing research

- **GitHub issues** filed by the plugin never contain real names, demo passwords, or interview quotes – see [Issues](issues.md#what-never-goes-to-github). If the product repository is public, you're told before anything is filed.
- Keep research folders in **private** repositories. Walkthrough screenshots can show invite links or other details of the environment that was tested.
- Everything the avatars say is marked as avatar output. Don't present it to others as customer evidence.
