# Walkthrough: test-travel-booker – FLOW-001 (Submit an expense report after a trip)

Date: 2026-09-20 | Environment: http://localhost:8765/ (local demo) | Profile version: 2 | Account: booker@demo.test
Demo data used: demo/data/hotel-invoice-hamburg.pdf, demo/data/restaurant-receipt-photo.png (offered but not used: demo/data/restaurant-receipt-blurry.png)

AVATAR REVIEW – NOT CUSTOMER EVIDENCE. Change requests become hypotheses at most.

Summary from the tester: I only got part of the way through the flow. The report reached "Submitted", but the restaurant photo was rejected and there was nowhere to enter a cost center. So the approver got an incomplete report: only the hotel invoice and no cost center.

## Steps taken
| # | What I wanted to do (my workflow) | What I did in the product | Result | Screenshot |
|---|---|---|---|---|
| 1 | Sign in quickly between two other tasks | Entered the demo email and password, clicked "Sign in" | Worked: it went straight to "New expense report" | 01-login.png, 02-app-start.png |
| 2 | Create an expense report for the Hamburg trip | Picked "Hamburg, customer visit, 2026-09-14 – 2026-09-15" from the Trip dropdown | Worked, but confusing: the trip ends on 15.09 while the hotel invoice runs 14–16.09. Nothing pointed out the mismatch. | 02-app-start.png |
| 3a | Upload the hotel invoice with amount and category | Uploaded hotel-invoice-hamburg.pdf, typed 315.00 by hand, left the category on Hotel, clicked "Add receipt" | Worked: "Receipt added." But it read nothing from the PDF, showed no filename until the receipt was added, and gave no policy warning | 03-hotel-added.png |
| 3b | Upload the restaurant receipt photo (edge case) | Uploaded restaurant-receipt-photo.png, amount 53.00, category Meals, clicked "Add receipt" | Failed: "Error 415: unsupported file type." The field says "PDF only". No way to add the meal without a file. | 04-photo-receipt.png |
| 4 | Assign the cost center | Looked for a cost center field; tried the "Trips" and "Expense reports" menu links | Failed / left the tool: no field anywhere, and both links point to "#" | 04-photo-receipt.png, 05-submitted.png |
| 5 | Submit for approval | Clicked "Submit for approval" | Technically worked ("Submitted. Your manager will be notified by email."), but the report had no meal receipt and no cost center. No check, no warning. | 05-submitted.png |

The blurry receipt was not tried: the file type check rejects every image, so it would fail the same way before any reading of the photo could matter.

## Review
### Fits my workflow
- Signing in and the one-page form are fast. I could finish the hotel line in a 5-minute gap, and there was no onboarding to sit through. [E0: industry assumption] [E2: INT-900]
- The trip is already in the dropdown, so I don't copy it from my Excel list of travel requests. [E0: industry assumption]
- "Your manager will be notified by email" matches how approvals already work: I send things to a manager and wait. [E3: INT-001, INT-002, INT-003]

### Change requests
- Add a required cost center field, ideally filled in from the trip | because: the finance controller sends back bookings without a cost center [E0: industry assumption] | priority: high
- Accept photos (JPG/PNG, phone upload) with manual amount entry as a fallback | because: colleagues hand over paper receipts; converting to PDF breaks the 5-minute gap [E0: industry assumption] [E2: INT-900] | priority: high
- Block or warn before submitting an incomplete report (missing cost center, failed receipt) | because: a report that comes back costs another approval round, and approvals already take a day to a week [E3: INT-001, INT-002, INT-003] | priority: high
- Policy warning when a line exceeds the limit (hotel 139 EUR/night vs. 130 EUR), with a reason field | because: nobody reads the travel policy PDF [E0: industry assumption] | priority: medium
- Read amount and category from the uploaded invoice | because: saves typing and mistakes when constantly interrupted [E0: industry assumption] | priority: medium
- Replace "Error 415" with a plain-language message | because: comfortable with web portals, but "415" means nothing [E2: INT-900] | priority: medium
- Flag invoice dates that don't match the trip dates | because: a likely reason for the report to come back [E0: industry assumption] | priority: low

### Where I would leave the tool
- Restaurant photo rejected → forward the photo to finance by email separately, which splits the report again [E0: industry assumption]
- No cost center field → write the cost center into an email to the manager or finance; at that point the tool saves nothing over email and Excel [E0: industry assumption]

### Core value touched
- None documented yet (profile section "Core value – do not touch" is still empty until phase 3). The flow as built makes rework after approval more likely, so it works against the critical assumption "Would switch to a single booking tool if it saves time on approvals" [E0].

### No basis (ask real customers)
- Whether travel bookers actually file expense reports for colleagues, or travelers file their own (the profile's jobs only cover booking and chasing approvals).
- Whether the expense report approver is the same manager who approves bookings (E3 covers booking approval only).
- Whether automatic receipt reading (OCR) would be trusted, or finance needs the paper originals anyway.

## Issues found (product defects, for the team)
| # | Step | What happened | Expected | Screenshot |
|---|---|---|---|---|
| 1 | 3b | Receipt photo rejected with "Error 415: unsupported file type"; images aren't accepted at all | Photo receipts accepted, or a clear message plus manual entry | 04-photo-receipt.png |
| 2 | 4 | No cost center field anywhere in the expense report | Required cost center field on the report | 03-hotel-added.png |
| 3 | 4 | "Trips" and "Expense reports" menu links (and presumably "Approvals") point to "#" and do nothing | Links open their pages | 05-submitted.png |
| 4 | 5 | "Submit for approval" accepted a report with no cost center and a failed receipt; the form stays filled afterwards with the old error showing | Validate required data before submit; show confirmation and a cleared or read-only report | 05-submitted.png |
| 5 | 3a | No policy warning for 139 EUR/night against the 130 EUR limit | Policy warning on the line | 03-hotel-added.png |
| 6 | 3a | Selected filename not shown until "Add receipt" is clicked | Filename shown next to the upload button | 03-hotel-added.png |
| 7 | 1 | Minor: browser console shows a 404 for favicon.ico | Favicon present, or no request | – |
