# Demo Data Manifest

Files in `demo/data/` that avatars may upload or work with during `/walkthrough`.
Never put real customer documents here. Everything is either provided by the team
as demo material or generated synthetically.

| File | Kind | Used by role(s) | Used in flow / job | Source | Description |
|---|---|---|---|---|---|
| hotel-invoice-hamburg.pdf | invoice (PDF) | test-travel-booker | FLOW-001 step 3 | synthetic (gen-2026-09-26) | "Hotel Fleetblick" Hamburg, 14–16.09.2026, EMPLOYEE-01 / COMPANY-DEMO-A. 2 × 139.00 room (7 %) + 2 × 18.50 breakfast (19 %), gross 315.00 EUR, VAT ID present. Happy path; room rate breaches the 130 EUR/night policy limit. |
| restaurant-receipt-photo.png | image (phone photo; PNG data despite .jpg extension) | test-travel-booker | FLOW-001 step 3 | synthetic (gen-2026-09-26) | "Zur Alten Musterwerft" Hamburg, 15.09.2026, 2 guests, 48.50 EUR (food 7 %, drinks 19 %), handwritten tip 4.50 → 53.00 EUR. Readable, slightly tilted. |
| restaurant-receipt-blurry.png | image (phone photo; PNG data despite .jpg extension) | test-travel-booker | FLOW-001 edge case | synthetic (gen-2026-09-26) | Same receipt as above, blurred, angled, left edge cut off, shadow over total and VAT block. Tests OCR failure / manual entry. |
| hotel-invoice-zurich-chf.pdf | invoice (PDF) | test-travel-booker | FLOW-001 edge case | synthetic (gen-2026-09-26) | "Hotel Limmatstein" Zürich, 1 night 10.09.2026, CHF 250.50 total (room 3.8 %, breakfast 8.1 %, city tax), fake MWST no., no EUR amount. Foreign currency; room ~235 EUR exceeds 180 EUR abroad limit. |
| hotel-invoice-no-vat-id.pdf | invoice (PDF) | test-travel-booker | FLOW-001 edge case | synthetic (gen-2026-09-26) | "Pension Heideruh" near Hamburg, 1 night 21–22.09.2026 (separate trip), 255.00 EUR cash. No VAT ID / tax no., no VAT breakdown, recipient without legal form. Incomplete invoice > 250 EUR. |
| train-ticket-db.pdf | ticket + invoice (PDF) | test-travel-booker | FLOW-001 / job "book train, flight, and hotel" | synthetic (gen-2026-09-26) | Fictional "Musterbahn" Munich ⇄ Hamburg 14/16.09.2026, 2nd class, booking code DEMO7K, 179.80 EUR (7 %). No cost center on ticket. |
| travel-policy.pdf | policy document (PDF, 2 pages) | test-travel-booker | job "check travel policy" | synthetic (gen-2026-09-26) | COMPANY-DEMO-A policy RL-FIN-03 v2.1: hotel 130 EUR DE / 180 EUR abroad, train 2nd class < 4 h, flights need manager approval, meal per diems, tips ≤ 10 %, VAT ID required > 250 EUR, cost center mandatory. |

HTML sources for all generated files are in `demo/data/src/`.

## Edge cases covered
- Receipt is a photo, not a PDF; handwritten tip on the receipt
- Blurry, angled, shadowed receipt photo (unreadable total)
- Foreign-currency invoice (CHF, Swiss VAT rates, no EUR amount)
- Invoice > 250 EUR without VAT ID or VAT breakdown
- Hotel rate above travel-policy limit (Germany and abroad)
- Mixed VAT rates on one receipt (restaurant food 7 % / drinks 19 %; hotel room 7 % / breakfast 19 %)
