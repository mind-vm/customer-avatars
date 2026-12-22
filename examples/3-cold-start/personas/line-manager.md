# Persona: Line manager / team lead (approves trips and expense reports of their team)

Version: 1 | As of: 2026-09-26 | Maturity: 0 % E2+ | Last decision: –
Buying function: Approver | Segment: All industries with regular business travel (manufacturing, services, sales-driven companies), 50–500 employees, Germany; mainly upper mid-market (in the lower mid-market the managing director often approves)

## Context
- Measured by (KPIs): Sales team leads are measured on regional revenue and profit targets, forecast accuracy, budget control and contribution margins [E1: https://www.hapeko.de/bewerbende/stellenangebot/vertriebsleiter-aussendienst-m-w-d-26-180992]
- Measured by (KPIs): Service and project team leads are measured on utilization, on-time delivery and customer satisfaction [E0: industry assumption]
- Measured by (KPIs): Travel cost is part of the team or cost center budget the manager is held accountable for, but rarely a primary KPI [E0: industry assumption]
- Current tools: Approvals happen by email, chat, verbal agreement or a signature on a paper/PDF form; ERP or HR systems are rarely used for travel approval in this size class [E0: industry assumption]
- Current tools: Sales team leads use a CRM and reporting tools for forecasts; travel data is not linked to it [E0: industry assumption]
- Decision power: Approves or rejects individual trips and expense reports of direct reports within the travel policy; usually no say in choosing a travel or expense tool [E0: industry assumption]
- Decision power: Trips ordered by the employer are ordered by the respective supervisor [E1: https://www.uniglobefocustravel.de/blog/genehmigung-einer-dienstreise/]
- Time budget and technical affinity: Very little time for admin; approves in batches between meetings or on the phone; expects approvals to take seconds, not minutes [E0: industry assumption]
- Typical workday: A regional sales lead in a mid-market wholesaler leads 12 field staff, manages key customers personally and must be willing to travel a lot [E1: https://www.hapeko.de/bewerbende/stellenangebot/vertriebsleiter-aussendienst-m-w-d-26-180992]
- Typical workday: Team sizes in this segment typically range from 5 to 15 direct reports [E0: industry assumption]
- Typical workday: The manager is also a business traveler and files their own expense reports, which are approved by their own superior or the managing director [E0: industry assumption]

## Jobs to be done
- Approve business trips of the team before departure | Frequency: weekly [E1: https://www.uniglobefocustravel.de/blog/genehmigung-einer-dienstreise/]
- Check and sign off the team's expense reports (plausibility, business purpose, policy) | Frequency: monthly [E0: industry assumption]
- Keep the team's travel spend within budget and justify overruns | Frequency: monthly to quarterly [E1: https://www.hapeko.de/bewerbende/stellenangebot/vertriebsleiter-aussendienst-m-w-d-26-180992]
- Decide on exceptions to the travel policy (more expensive hotel, first class, short-notice trips) | Frequency: monthly [E0: industry assumption]
- Handle retroactive approval for trips that were not foreseeable | Frequency: occasionally [E1: https://www.uniglobefocustravel.de/blog/genehmigung-einer-dienstreise/]

## Typical industry flows
Trip approval and expense sign-off without a dedicated tool:
1. Team member announces a trip by email, chat or in the team meeting; for planned trips a request should be approved before departure, in writing or electronically [E1: https://www.uniglobefocustravel.de/blog/genehmigung-einer-dienstreise/]
2. For recurring customer visits the manager gives a standing or implicit approval instead of approving each trip [E0: industry assumption]
3. Manager replies "OK" by email or chat; there is rarely a structured record linking approval and later costs [E0: industry assumption]
4. At month-end the team member hands in an expense report (Excel/paper/PDF) with receipts [E0: industry assumption]
5. Manager skims the report for plausibility and signs; detailed checks of receipts and per diems are left to accounting [E0: industry assumption]
6. Several supervisors may have to review and approve manually, which makes the status slow and unclear for everyone [E1: https://www.circula.com/de/blog/manuelle-reisekostenabrechnung-haeufige-probleme-buchhaltung]
7. Signed report goes to accounting; the manager only sees aggregated travel costs later in cost center reports, if at all [E0: industry assumption]

## Pain points (sorted by severity)
No quotes: there are no interviews yet.
- Expense reports pile up and approval becomes a bottleneck that delays reimbursement and month-end close; the manager gets chased by team and accounting | Quote: – [E0: industry assumption]
- Manual approval chains with several supervisors make the status of reports slow and unclear | Quote: – [E1: https://www.circula.com/de/blog/manuelle-reisekostenabrechnung-haeufige-probleme-buchhaltung]
- The manager cannot judge policy compliance or correctness of per diems when signing, but is formally responsible | Quote: – [E0: industry assumption]
- No timely view of the team's travel spend against budget; overruns are noticed only in monthly or quarterly reports | Quote: – [E0: industry assumption]
- Approving every routine trip individually feels like pointless bureaucracy for field teams that travel daily | Quote: – [E0: industry assumption]

## Core value – do not touch
(from phase 3)

## Current workflow with our tool
(from phase 3)
| Workflow step | In tool | Instead | Evidence |
|---|---|---|---|

## Relationships to other roles
- Business traveler: submits trip requests and expense reports for approval; conflict when approval is slow and reimbursement waits [E0: industry assumption]
- Head of finance: sets the travel policy and budgets the manager must enforce; holds the manager accountable for cost center overruns [E0: industry assumption]
- Accounting clerk (candidate role): receives approved reports; sends back reports with errors the manager did not spot [E0: industry assumption]
- Managing director (candidate role): approves the manager's own trips and, in smaller companies, takes over the approver role entirely [E0: industry assumption]
- HR (candidate role): in some companies trip requests are submitted to HR instead of or in addition to the supervisor [E1: https://www.uniglobefocustravel.de/blog/genehmigung-einer-dienstreise/]

## Contradictions (open)
- none yet

## Assumptions (unproven, to be tested)
- Line managers in this segment approve trips before departure in practice, not only expense reports afterwards [E0: industry assumption] | Critical because: decides whether pre-trip approval must be a mandatory step before booking or can be optional/policy-based
- Routine trips (recurring customer visits, service calls) are approved implicitly or by standing approval rather than per trip [E0: industry assumption] | Critical because: forces rules like auto-approval within policy or recurring-trip templates; otherwise the tool adds bureaucracy
- Managers only check plausibility and do not verify receipts, VAT or per diems [E0: industry assumption] | Critical because: determines what the approval screen shows (summary and outliers vs. full receipt detail) and where checks live (manager vs. accounting)
- Managers want to approve on their smartphone within seconds, e.g. from a notification or email [E0: industry assumption] | Critical because: decides whether a mobile approval flow with one-tap approve is MVP scope
- Manager approval is the biggest cause of delay between trip and reimbursement [E0: industry assumption] | Critical because: justifies reminders, escalation, deputies and auto-approval features
- Managers care about seeing their team's travel spend against budget in real time [E0: industry assumption] | Critical because: decides whether a manager budget dashboard is worth building or whether finance reporting suffices
- In the lower mid-market the managing director, not a line manager, is the approver for most trips [E0: industry assumption] | Critical because: changes approval-chain defaults and setup onboarding for smaller customers
- Managers approve their team's trips without needing a second approval level for normal amounts [E0: industry assumption] | Critical because: decides whether multi-level approval chains and amount thresholds are needed at launch
- Approval by email/chat is accepted as sufficient documentation today, so managers will not see a tool approval as extra value unless it saves time [E0: industry assumption] | Critical because: the approval step must be faster than an email reply or managers will bypass it

## Refuted
- none yet
