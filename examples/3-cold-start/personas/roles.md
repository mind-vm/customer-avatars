# Role Register

As of: 2026-09-26 | Market: Mid-sized companies (50–500 employees) in Germany, all industries with regular business travel (manufacturing, services, sales-driven companies); tool covers business travel from booking to expense reporting

Segments used below:
- **Lower mid-market** = 50–150 employees (typically no dedicated finance team beyond 1–3 people, bookkeeping often partly with an external tax advisor, no IT department of its own or a very small one)
- **Upper mid-market** = 150–500 employees (own accounting team, HR department, often a works council and an internal IT function)
- **All** = both segments

| Role | File | Buying function | Segment | Evidence | Status |
|---|---|---|---|---|---|
| Business traveler (field sales, service technician, project staff, manager on the road) | business-traveler.md | User | All | [E0] | active |
| Line manager / team lead (approves trips and expense reports of their team) | line-manager.md | Approver | All (upper mid-market mainly; in lower mid-market often the managing director) | [E0] | active |
| Accounting clerk (checks expense reports, receipts, VAT, posts and exports to DATEV) | accounting-clerk.md | Recipient, User | All (upper mid-market in-house; lower mid-market partly shared with external tax advisor) | [E0] | candidate |
| Head of finance / commercial director (Kaufmännische Leitung, owns travel cost budget and month-end close) | head-of-finance.md | Buyer | Upper mid-market | [E0] | active |
| Managing director / owner (Geschäftsführer, signs contracts, final approver for own and senior staff trips) | managing-director.md | Buyer, Approver | Lower mid-market | [E0] | candidate |
| Office manager (books trips for others, maintains travel policy and user list) | office-manager.md | Administrator, User | Lower mid-market | [E0] | candidate |
| Team / executive assistant (books trips on behalf of managers and teams) | team-assistant.md | User | Upper mid-market | [E0] | candidate |
| HR / payroll administrator (receives taxable parts of reimbursements, maintains employee master data) | hr-administrator.md | Recipient, Administrator | Upper mid-market | [E0] | candidate |
| IT administrator (SSO, user provisioning, security and data protection review) | it-administrator.md | Administrator, Approver | Upper mid-market | [E0] | candidate |
| Works council member (co-determination on tools that can monitor employee behavior) | works-council.md | Approver | Upper mid-market (companies with a works council) | [E0] | candidate |
| External tax advisor (Steuerberater, receives bookings via DATEV, does VAT and year-end work) | tax-advisor.md | Recipient | Lower mid-market | [E0] | candidate |

Buying functions: User, Buyer, Approver, Administrator, Recipient
Status: active (has a profile) | candidate (probably exists, relevance unclear; no profile yet) | removed

## Open role questions
- Is the team/executive assistant a separate role from the office manager, or the same booking-on-behalf job that only changes title with company size? If the same, merge into office-manager.md. → [SIG-xxx]
- In the lower mid-market, does the managing director really act as buyer and approver in one person, or does an authorized officer (Prokurist) or the head of finance take over from around 100 employees? Where is the size boundary? → [SIG-xxx]
- Who is the Administrator in the upper mid-market: finance (policy, cost centers), HR (employee data), or IT (SSO, provisioning)? Possibly split between all three, which would change the admin UI and onboarding. → [SIG-xxx]
- Does a works council actually block or delay tool introductions in practice (co-determination on technical systems that can monitor behavior), making it a real Approver, or is it a formality? → [SIG-xxx]
- How much of accounting is done by an external tax advisor in the lower mid-market? If most receipts go straight to the tax advisor, the tax advisor may be the main Recipient and the internal accounting clerk shrinks to a forwarding role. → [SIG-xxx]
- Is there a dedicated travel manager role anywhere in 50–500 employees, or does it only appear above 500? Currently not in the register. → [SIG-xxx]
- Does procurement act as Buyer (or gatekeeper for travel agency / hotel contracts) in the upper mid-market, especially in manufacturing? → [SIG-xxx]
- Is the data protection officer (often external in this size class) an Approver in the purchase decision, or only consulted? → [SIG-xxx]
- Do service technicians and field sales staff (frequent, short, recurring trips) behave so differently from occasional travelers that they need separate profiles? → [SIG-xxx]

## Change history
- 2026-09-26 (no DEC, initial cold start): register created from intent.md, all roles at E0.
- 2026-09-26 (no DEC, cold-start confirmation by team): active set narrowed to business-traveler, line-manager, head-of-finance; accounting-clerk, managing-director, office-manager set to candidate.
