# Interview Round 2026-09-26 – Discovery

- Date: 2026-09-26
- Type: discovery (before launch)
- Roles: Travel booker, Finance controller (one interviewee per interview, one role each)
- Time budget: 45 minutes per interview – about 20 minutes for the fixed questions, about 25 minutes (≈ 5 topics × 5 minutes) for the role-specific questions
- **Consent and pseudonymization:** Ask for consent to take notes (and to record, if you record) before you start. Raw notes go only into `private/`. Then run `/new-interview private/<file>` – it replaces company and person names with pseudonyms (`COMPANY-X`, `PERSON-X`). Never write real names anywhere else in the repo.

Interviewer rules:
- Ask about the past and concrete behavior. Never "Would you use …?" or "Do you want feature X?".
- The italic notes are for the interviewer only. Do not read them out and do not explain what you are testing.
- If the interviewee proposes a solution, write it down, then ask: "What problem would that solve for you? When did that last happen?"
- Note for every answer whether it came up unprompted or in response to a targeted question.

## Fixed questions (from guides/discovery-interview.md)

1. "Tell me about the last time you did [task], from start to finish." (Booker: booked a business trip. Controller: closed travel expenses for a month.)
2. "What was the most time-consuming or annoying part?"
3. "What have you already tried to improve it?"
4. "Who else is involved? Who has to approve, who receives the result?"
5. "What are you measured on in your role?"

## Travel booker – targeted questions

1. "Think of the last trip you booked that was a routine trip – nothing unusual about cost or destination. What happened between finding the option and actually booking it?" Follow-ups: "Did anyone have to OK it before you booked? How did you know whether it was within the travel policy? What happened the last time someone booked before getting an OK?"
   _tests critical assumption 2 (book directly within policy) and the open contradiction on it (SIG-001: at COMPANY-A, B, C bookers waited for approval; unclear whether the trips were within policy). Key point: find out explicitly whether the trip was within policy._

2. "Tell me about the last time you checked whether something was allowed under your travel policy – for example a hotel price or a flight class. How did you find out?" Follow-ups: "Where is the policy kept? How long did it take? What did you do when you weren't sure?"
   _tests SIG-004 (1 company – booker does not know what the long policy PDF allows); also shows whether "within policy" can be judged at all (critical assumption 2)._

3. "Tell me about the last time a booking or travel request came back to you from accounting or finance. What was missing or wrong?" Follow-ups: "How often did that happen last month? What did it cost you to fix it?"
   _tests SIG-002 (1 company – bookings without a cost center are sent back by finance). Do not mention cost centers; see if they come up unprompted._

4. "After the last trip you booked, what happened with the receipts and the expense report? Who filled it in, who submitted it, and what did you have to do?"
   _tests critical assumption 3 (the booker, not the traveler, submits expense reports)._

5. "Tell me about the last time your team started using a new tool or changed how you book trips. How did that come about, who decided, and what made it worth the change?" Follow-ups: "Is there a tool you tried and dropped? Why?" / "Last time an approval was late, what did it cost you – time or money?"
   _tests critical assumption 1 (would switch to a single booking tool if it saves time on approvals). Look for actual past switches and what triggered them, not for agreement with the idea._

## Finance controller – targeted questions

(No finance controller has been interviewed yet – every statement in this profile is E0.)

1. "Walk me through how travel costs got into your accounting last month – from the receipt to the posting." Follow-ups: "Which system do you post in? How does the data get there – typed, imported, exported from somewhere? Last time you looked at or bought software that touches accounting, what did it have to do before you signed off?"
   _tests critical assumption 1 (DATEV export is a must-have for purchase). Do not name DATEV; see if it comes up. Also checks the E0 context "Current tools: DATEV, Excel" and "Decision power: co-decides on software budget"._

2. "Tell me about the last trip at your company that needed an approval before booking. Who approved it, and where were you involved?" Follow-ups: "Is there an amount above which someone else has to approve? Who set that rule? When did you last get involved in a single trip before it was booked?"
   _tests critical assumption 2 (finance pre-approves trips above a cost limit) and the open role question in personas/roles.md ("Who approves trips: line manager, finance, or managing director?"). Note: SIG-003 (decision-ready) found no company where finance is the approver – so far team lead, head of service, managing director, plant manager._

3. "Think of last month's close. In what form did the travel receipts reach you – paper, photos, PDFs, email forwards? Roughly how many of each?" Follow-ups: "Which kind causes the most work? What happened with the last receipt that was missing?"
   _tests critical assumption 3 (receipts arrive mostly as PDFs); also the E0 pain point "missing receipts delay the month-end close"._

4. "Tell me about the last time a booking or expense report reached you without everything you need to post it. What was missing, and what did you do?"
   _tests SIG-002 from the finance side (1 company, so far only the booker's view of "sent back without a cost center"). Do not mention cost centers; see if they come up._

5. "Tell me about the last time you found out that a trip did not follow the travel policy. When did you find out, and what happened then?"
   _tests the E0 pain point "bookings outside policy are only discovered after the trip" and the E0 job "enforce travel policy"; also the finance view of SIG-004 (policy unclear to bookers)._

## Next time

- Nothing dropped for time in this round.
- Not included on purpose:
  - SIG-001 (slow approvals) and SIG-003 (who approves varies) are already decision-ready → `/decision-proposal`, not more interviews. Approval questions above only target the open critical assumptions.
  - No open hypotheses in `hypotheses/` and no results in `results/`, so there are no hypothesis or "no basis" questions.
