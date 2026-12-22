> ⚠ Avatar output, not customer evidence – test-travel-booker: 20 % E2+, critical assumptions tested 0 of 3. Mostly assumptions – treat as a guess.

# Walkthrough: test-travel-booker – FLOW-001 (Submit an expense report after a trip)

Date: 2026-09-26 | Environment: http://localhost:8765/ (local demo) | Profile version: 1 | Account: booker@demo.test
Runs: 2 | Demo data used: demo/data/hotel-invoice-hamburg.pdf, demo/data/restaurant-receipt-photo.png (offered but not used in either run: demo/data/restaurant-receipt-blurry.png) | Previous walkthrough: results/walkthroughs/2026-09-20-test-travel-booker-submit-expense-report/

Change requests become hypotheses at most. "Stable" = found in all runs.

Both runs completed the flow: the report reached "Submitted" with both receipts and cost center 4100 Sales.

## Review
### Fits my workflow
- The whole flow is on one page and takes about 2–5 minutes, which fits booking in 5-minute gaps with no onboarding [E0: industry assumption] [E2: INT-900] | stable
- A phone photo of a receipt is accepted like a PDF, so nothing has to be scanned | stable
- The cost center is required before submit ("Please choose a cost center."), so the finance controller doesn't send the report back for a missing one [E0: industry assumption] | stable
- Trip and cost center are dropdowns, so nothing is copied from the Excel list of travel requests [E0: industry assumption] | unstable

### Change requests
- Make "Expense reports" / "Approvals" a list of submitted reports with status and approver | because: chasing missing approvals is a weekly job and slow approvals are the top pain point [E2: INT-900] | priority: high | stable
- Policy warning on the line when a receipt breaks the policy (hotel 139 > 130 EUR/night), before submit | because: nobody reads the policy PDF [E0: industry assumption]; a rejection costs more days of approval [E2: INT-900] | priority: high | stable
- Show whose trip it is (the traveler), and whose manager gets the report | because: the booker files for a colleague; "Your manager will be notified" sounds like the booker's own boss (open critical assumption "The booker, not the traveler, submits expense reports" [E0]) | priority: high (run 2) / medium (run 1) | stable
- Read amount, date (and VAT) from the PDF or photo, editable afterwards | because: typing every amount costs time in 5-minute gaps [E0: industry assumption] [E2: INT-900] | priority: medium | stable
- Separate fields for tip, VAT rates and guests on meal receipts | because: the finance controller needs complete receipts [E0: industry assumption]; no basis for how strict finance is | priority: low | stable
- Warn when receipt dates fall outside the trip dates (hotel to 16.09, trip ends 15.09) | because: a likely reason the report comes back [E0: industry assumption] | priority: medium | unstable (run 1 as change request; run 2 as defect and "no basis")
- Show the file name/preview right after choosing a file, and let me edit or remove a row | because: after an interruption I need to see where I left off [E0: industry assumption] | priority: medium | unstable (the missing file name is a stable defect, see #2)
- Remind the approver from the status view | because: weekly approval chasing [E2: INT-900] | priority: high | unstable
- Suggest the cost center from the trip or traveler | because: the booker had to guess "4100 Sales"; finance sends back wrong cost centers [E0: industry assumption] | priority: medium | unstable

### Where I would leave the tool
- After submitting → back to email and the Excel list to track and chase the approval, because there is no status view [E2: INT-900] | stable

### Core value touched
- None can be marked: the profile has no "Core value – do not touch" yet (phase 3). Both runs note that the flow ends at "Submitted" and doesn't help with the top pain point, slow approvals [E2: INT-900], which the critical assumption "Would switch to a single booking tool if it saves time on approvals" [E0] depends on. | stable

### No basis (ask real customers)
- Whether the booker or the traveler submits expense reports (open critical assumption [E0]) | stable
- How much VAT/tip/guest detail finance needs on meal receipts | stable
- Who decides the cost center: booker, traveler, or finance | stable
- What should happen when hotel dates don't match the trip dates | unstable

## Issues found (product defects, for the team)
| # | Step | What happened | Expected | Screenshot | Stable |
|---|---|---|---|---|---|
| 1 | After submit | "Expense reports", "Approvals" and "Trips" menu links point to "#" and do nothing | Pages listing reports and approval status | run-1/08-expense-reports-link-dead.png, run-2/08-nav-approvals-dead-link.png | stable |
| 2 | 3 | No file name or preview after choosing a file until "Add receipt" is clicked | Chosen file shown right away | run-1/03-hotel-uploaded-no-feedback.png, run-2/03-hotel-uploaded-no-feedback.png | stable |
| 3 | 5 | After "Submitted", the form stays editable, "Submit for approval" stays active, old "Receipt added." message still shown; no report ID or approver name | Report locked/read-only with ID and approver | run-1/07-submitted.png, run-2/07-submitted.png | stable |
| 4 | 2/3 | Hotel invoice 14–16.09 vs. trip 14–15.09: no mismatch flagged | Date mismatch warning (or correct trip data) | run-1/04-hotel-added-no-policy-warning.png, run-2/04-hotel-added-no-policy-warning.png | stable |
| 5 | 3 | 139 EUR/night accepted without a policy warning (limit 130 EUR) | Policy warning on the line / flag for approver | run-1/04-hotel-added-no-policy-warning.png, run-2/04-hotel-added-no-policy-warning.png | stable |
| 6 | 1 | Console 404 for /favicon.ico (cosmetic) | Favicon present | run-1/01-login.png, run-2/01-login.png | stable |

## Compared with the previous walkthrough
Previous walkthrough (2026-09-20) had one run, so it had no stable/unstable marks. It lists profile version 2, while the current profile is version 1.
- **Resolved:**
  - Photo receipts rejected with "Error 415" (defect #1; change requests "accept photos" and "plain-language 415 message"): PNG now accepted.
  - No cost center field (defect #2; change request "required cost center field"): the field exists and is required.
  - Submit accepted a report without cost center (part of defect #4; change request "block incomplete report"): submit is now blocked without a cost center.
  - Leave-the-tool points "photo rejected → email" and "no cost center → email": gone.
- **Still open:**
  - Dead "Trips" / "Expense reports" / "Approvals" links (defect #3 → now #1)
  - Form stays filled/editable after submit with the old message showing (rest of defect #4 → now #3)
  - No policy warning for 139 vs. 130 EUR/night (defect #5 / change request → now #5)
  - File name not shown until "Add receipt" (defect #6 → now #2)
  - favicon 404 (defect #7 → now #6)
  - Read amount/category from the invoice (change request)
  - Invoice dates outside trip dates not flagged (change request → now also defect #4)
- **New:**
  - Status list of submitted reports with approver (high, stable) and the new leave-the-tool point "after submit → email/Excel to chase approvals" (stable). This came up now because the flow reaches "Submitted" for the first time.
  - Show the traveler and whose manager gets the report (stable)
  - Fields for tip, VAT rates, guests on meal receipts (stable)
  - Cost center suggestion from trip/traveler; remind approver; edit/remove rows (unstable)
  - Not tested either time: blurry receipt (OCR failure). Both runs skipped it because the product never reads receipts.

## Run details
### Run 1

#### Steps taken
| # | What I wanted to do (my workflow) | What I did in the product | Result (worked / confusing / failed / left the tool) | Screenshot |
|---|---|---|---|---|
| 1 | Sign in quickly between two other tasks | Opened the login page and entered booker@demo.test / [password omitted] | Worked. Login went straight to "New expense report". The only console error was a missing favicon (404). | 01-login.png |
| 2 | Start a report for my colleague's Hamburg trip | Saw the form and picked "Hamburg, customer visit, 2026-09-14 – 2026-09-15" | Worked, but confusing. The trip ends on 15.09, while the hotel invoice covers 14–16.09 (2 nights). Nothing flagged the mismatch. The report also doesn't show which traveler it's for. | 02-new-report-form.png |
| 3 | Upload the hotel invoice (PDF) | Clicked "Upload receipt (PDF or photo)" and chose hotel-invoice-hamburg.pdf | Confusing. There was no feedback after choosing the file: no file name, no preview, no amount filled in. I couldn't tell whether the upload had worked. | 03-hotel-uploaded-no-feedback.png |
| 4 | Enter the amount and category for the hotel | Typed 315.00, left the category on Hotel, clicked "Add receipt" | Worked. A row appeared with the right file, Hotel and 315.00. There was no warning that the room rate (139 EUR/night) is over the 130 EUR policy limit. | 04-hotel-added-no-policy-warning.png |
| 5 | Upload the restaurant receipt photo (edge case: photo, not PDF) | Uploaded restaurant-receipt-photo.png, typed 53.00, chose Meals, clicked Add | Worked. The PNG was accepted and the total showed 368.00 EUR. Nothing was read from the photo automatically, and there was no field for the tip, guests or VAT split. | 05-both-receipts-added.png |
| 6 | Make sure the report can't go out without a cost center (finance sends those back) | Clicked "Submit for approval" without a cost center | Worked. The message "Please choose a cost center." blocked the submit. | 06-cost-center-required.png |
| 7 | Assign the cost center and submit | Chose 4100 Sales (customer visit) and submitted | Worked. The message said "Submitted. Your manager will be notified by email." It didn't name the approver, show a report number or show a status. The form stayed editable and the old "Receipt added." message was still on screen. | 07-submitted.png |
| 8 | Check the status so I can chase the approval later | Clicked "Expense reports" in the menu | Failed. The link goes to "#" and the page doesn't change, so I can't find the submitted report anywhere. | 08-expense-reports-link-dead.png |

I did not test the blurry receipt (restaurant-receipt-blurry.png). The product never reads anything from uploaded files, so every receipt already means typing the amount by hand. That handling would be no different for a blurry photo.

#### Review
##### Fits my workflow
- The whole thing fits in one screen and about 2 minutes. That matters because I work in 5-minute gaps between interruptions [E0: industry assumption] and I dislike long onboarding [E2: INT-900].
- A cost center is required before submitting. That directly prevents the finance controller from sending the report back [E0: industry assumption].
- Photos are accepted like PDFs, so the "photo, not a PDF" edge case works.

##### Change requests
- Make "Expense reports" a list of my submitted reports with their status and the approver's name | because: I chase missing approvals every week, and right now I lose sight of the report once it's submitted [E2: INT-900] | priority: high
- Show a policy warning on the line when a receipt breaks the policy (hotel 139 > 130 EUR/night), so I can deal with it before the approver bounces it | because: nobody reads the policy PDF, and every back-and-forth delays approval [E0: industry assumption] [E2: INT-900] | priority: high
- Show the file name or a preview right after choosing a file, and let me edit or remove a row | because: I get interrupted in the middle of a task and need to see where I left off [E0: industry assumption] | priority: medium
- Read the amount and date from the PDF or photo | because: it saves typing in short gaps, but only if it's reliable [E2: INT-900 dislikes effort; E0 rest] | priority: medium
- Show who the traveler is and warn when receipt dates fall outside the trip dates (hotel until 16.09, trip ends 15.09) | because: I file reports for colleagues, not myself, so I have to be able to see whose trip it is [E0: critical assumption, open] | priority: medium
- Fields for VAT split, tip and guests on meal receipts | because: the finance controller needs complete receipts [E0: industry assumption] | priority: low (see "No basis")

##### Where I would leave the tool
- After submitting. Because I can't see the report's status, I'd be back to my Excel list and email to track the approval. That's exactly where the tool should save me time [E2: INT-900].

##### Core value touched
- My profile has no "Core value – do not touch" section yet (it's filled in phase 3), so I can't mark anything here. The critical assumption "The booker, not the traveler, submits expense reports" [E0, open] affects the whole flow. The UI works for me as booker, but it never shows whose trip it is, so it doesn't really support that either way.

##### No basis (ask real customers)
- Whether bookers submit expense reports at all, rather than the travelers themselves. I have no basis for that – you should ask real customers.
- Whether finance needs the VAT split, tip or guest details from the booker. I have no basis for that – you should ask real customers.
- Whether the right cost center for a customer visit is really "Sales", or whether the traveler has to say which one. I have no basis for that – you should ask real customers.

#### Issues found (product defects)
| # | Step | What happened | Expected | Screenshot |
|---|---|---|---|---|
| 1 | 8 | "Expense reports" (and "Trips" and "Approvals", which also point to "#") doesn't navigate anywhere | A list of reports with their status | 08-expense-reports-link-dead.png |
| 2 | 3 | No feedback after choosing a file: no file name and no confirmation until "Add receipt" is clicked | The selected file is shown right away | 03-hotel-uploaded-no-feedback.png |
| 3 | 7 | After submitting, the form stays editable and "Submit for approval" can still be clicked. The old "Receipt added." message is still shown next to "Submitted." | The report is locked or read-only after submit, with a report ID and the approver's name | 07-submitted.png |
| 4 | 2/4 | Hotel invoice dates (14–16.09) are outside the trip dates (14–15.09), and nothing is flagged | A warning about the date mismatch | 04-hotel-added-no-policy-warning.png |
| 5 | 4 | The room rate is over the 130 EUR/night policy limit and there's no warning | A policy warning on the line | 04-hotel-added-no-policy-warning.png |
| 6 | 1 | favicon.ico returns 404 in the console (cosmetic) | – | 01-login.png |

### Run 2

#### Steps taken
| # | What I wanted to do (my workflow) | What I did in the product | Result (worked / confusing / failed / left the tool) | Screenshot |
|---|---|---|---|---|
| 1 | Sign in quickly between two other tasks | Entered booker@demo.test / [password omitted] and clicked "Sign in" | Worked. It went straight to "New expense report", with no onboarding. The only console error was a 404 for favicon.ico. | 01-login.png, 02-app-start.png |
| 2 | Create the report for my colleague's Hamburg trip | Picked "Hamburg, customer visit, 2026-09-14 – 2026-09-15" in the Trip dropdown | Confusing. The trip ends on 15.09, but the hotel invoice covers 14–16.09. Nothing shows who the traveler is: the form only says "Signed in as booker@demo.test". | 02-app-start.png |
| 3 | Upload the hotel invoice PDF, amount and category | Clicked "Upload receipt (PDF or photo)", chose hotel-invoice-hamburg.pdf, typed 315.00 by hand, kept category "Hotel", clicked "Add receipt" | Worked, with gaps. After the upload nothing showed the filename, and the amount wasn't read from the PDF. The 139 EUR/night room rate went through with no warning about the 130 EUR policy limit. | 03-hotel-uploaded-no-feedback.png, 04-hotel-added-no-policy-warning.png |
| 4 | Upload the restaurant photo (edge case: photo, not PDF) | Uploaded restaurant-receipt-photo.png, typed 53.00 (48.50 + 4.50 tip), picked "Meals", clicked "Add receipt" | Worked. The PNG was accepted and the total is 368.00 EUR. There are no fields for the tip, VAT split or guests, so I had to type the tip into the total. | 05-both-receipts-added.png |
| 5 | Make sure I can't forget the cost center when someone interrupts me | Clicked "Submit for approval" without a cost center | Worked. It showed "Please choose a cost center." | 06-validation-cost-center.png |
| 6 | Assign the cost center | Picked "4100 Sales" (my guess, since it was a customer visit) | Confusing. The tool gives no hint which cost center belongs to the traveler or the trip. | 07-submitted.png |
| 7 | Submit for approval | Clicked "Submit for approval" | Worked, with a doubt. It said "Submitted. Your manager will be notified by email." "Your manager" would be my manager, not the traveler's. The form stays editable and the submit button stays active. | 07-submitted.png |
| 8 | See the status so I can chase the approval later | Clicked "Expense reports", then "Approvals" in the top menu | Failed. Both links only go to `#` and nothing changes. I can't see where my report is, so I would go back to chasing by email. | 08-nav-approvals-dead-link.png |

#### Review
##### Fits my workflow
- The whole flow is on one page and took well under 5 minutes. That fits how I work: I get interrupted constantly and book in 5-minute gaps [E0: industry assumption], and I dislike long onboarding [E2: INT-900].
- A phone photo of a receipt is accepted just like a PDF, so I don't have to scan anything.
- The required cost center check stops the Finance controller from sending the report back for a missing cost center [E0: industry assumption].
- Trip and cost center are dropdowns, so I don't have to copy anything from my Excel list [E0: industry assumption].

##### Change requests
- Show the status of submitted reports and approvals, with a way to remind the approver (the "Expense reports" and "Approvals" pages) | because: chasing missing approvals is a weekly job for me, and slow approvals are my worst pain point [E2: INT-900] | priority: high
- Warn about policy breaches on the receipt (for example "Hotel 139 EUR/night > 130 EUR limit") before I submit | because: the travel policy is a PDF nobody reads [E0: industry assumption]. If the manager rejects the report later, I lose more days [E2: INT-900] | priority: high
- Show who the traveler is and whose manager gets the report, or let me pick the traveler | because: I'm handling this for a colleague, and "Your manager will be notified" sounds like the report goes to my boss. Whether the booker or the traveler submits expense reports is still an open critical assumption [E0] | priority: high
- Read the amount, date and VAT from the PDF or photo, and let me correct them | because: I book in 5-minute gaps, and typing every amount by hand costs time [E0: industry assumption] | priority: medium
- Suggest the cost center from the trip or the traveler | because: the Finance controller sends back bookings with a wrong or missing cost center [E0: industry assumption]. I had to guess "4100 Sales". | priority: medium
- Separate fields for tip, VAT rates and guests on meal receipts | because: the Finance controller needs proper receipts [E0: industry assumption]. I have no basis for how strict finance is about tip or VAT detail, so ask real customers. | priority: low

##### Where I would leave the tool
- After submitting. There's no working status view, so to chase the approval I'd go back to email and my Excel list. My weekly approval-chasing job, and the time savings the first critical assumption depends on, don't happen in this tool [E2: INT-900].

##### Core value touched
- My profile doesn't define a core value yet ("from phase 3"), so I can't say if this was touched. The closest thing is my top pain point, slow approvals [E2: INT-900]. This flow ends at "submitted" and gives no help after that.

##### No basis (ask real customers)
- Whether the booker or the traveler submits expense reports in practice. This is a critical assumption that is still open [E0], and this flow assumes the booker does it.
- Whether the booker is allowed to pick the cost center, or the traveler or finance decides it.
- How much detail finance needs on VAT and tips for the restaurant receipt.
- What should happen when the hotel dates (14–16.09) don't match the trip dates (14–15.09).

#### Issues found (product defects)
| # | Step | What happened | Expected | Screenshot |
|---|---|---|---|---|
| 1 | 8 | The "Expense reports", "Approvals" (and presumably "Trips") links point to `#` and do nothing | Pages listing reports and approval status | 08-nav-approvals-dead-link.png |
| 2 | 3 | After choosing a file there was no filename or preview until "Add receipt" was clicked | The chosen file is shown right away | 03-hotel-uploaded-no-feedback.png |
| 3 | 7 | After "Submitted", the form stays editable and "Submit for approval" can still be clicked (I didn't click it again, so I couldn't confirm a double submit) | The form locks or resets, or shows a read-only submitted report | 07-submitted.png |
| 4 | 2 | The Hamburg trip ends 2026-09-15, but the hotel invoice for the same trip runs to 16.09. No mismatch warning was shown | Trip data matches the booking, or the date mismatch is flagged | 04-hotel-added-no-policy-warning.png |
| 5 | 3 | The 139 EUR/night room rate was accepted with no policy check (the demo data says it breaches the 130 EUR limit) | A policy breach warning or flag for the approver | 04-hotel-added-no-policy-warning.png |
| 6 | 1 | Console error: 404 for /favicon.ico | Favicon exists (cosmetic) | 01-login.png |

I didn't upload the blurry receipt because the task didn't ask for it. The OCR-failure edge case is still untested: the tool never tried to read any receipt, so every amount is typed by hand anyway.
