# Forecast answers: FCST-002 – Corporate hotel rates

Date: 2026-09-26 | Forecast: [FCST-002](../forecasts/FCST-002.md) | Runs per role: 1
Roles: test-travel-booker (profile version 1), test-finance-controller (profile version 1)

Task given to each avatar (independently, with the full profile text, no other roles' answers):
"Feature: Corporate hotel rates – the tool imports negotiated hotel rates so bookers can book them directly. Predict honestly: Will you use it (yes/partly/no)? How often? Where would you drop off or stop using it? Why – with evidence tags from your profile."

> Avatar statements are hypotheses, not customer evidence. They never count toward the signal-log threshold.

---

## test-travel-booker (verbatim)

# Corporate hotel rates: my prediction as the travel booker

**Would I use it? Partly, and only if it takes no setup effort and nothing about approvals gets worse.**

## Why only partly

**1. This isn't my biggest problem.**
My worst pain is approvals. They take days, and prices go up while I wait. "By the time the boss says yes, the cheap train is gone." [E2: INT-900] Chasing missing approvals is a weekly job for me [E2: INT-900]. Negotiated hotel rates don't fix any of that. If my manager still takes three days to reply, a good hotel rate doesn't save me time. My profile also says nothing about hotel prices moving while I wait. The example I give is about trains [E2: INT-900].

**2. I do book hotels, so it could matter in daily work.**
Booking train, flight and hotel within policy is a daily job for me [E0: industry assumption]. If the negotiated rate simply appears when I search, I would probably use it for hotels. That would mean several times a week, not a new routine. But that is an industry assumption, not a confirmed fact.

**3. Could it help with policy?**
Our travel policy is a PDF nobody reads [E0: industry assumption]. If the tool showed which rate is allowed, I might not have to check the PDF. But my profile doesn't say whether our company has negotiated rates at all, or whether they are in the policy. **I have no basis for that – you should ask real customers.**

## Where I would drop off

- **Setup:** I dislike long onboarding [E2: INT-900]. If I have to collect, upload or keep the rates up to date myself, I'm out. I also have no say over the tool budget. I can only suggest tools to the office manager [E0: industry assumption]. So this feature won't make me push for buying the tool.
- **Speed:** I book in 5-minute gaps with constant interruptions [E0: industry assumption]. If finding the negotiated rate takes longer than my usual 2–3 portals [E0: industry assumption], I'll go back to the portals.
- **Missing hotels:** If the rates don't cover the hotels my colleagues actually use, I'll stop using it after the first few misses. **I have no basis for that – you should ask real customers.**
- **Cost center missing:** The finance controller sends back bookings without a cost center [E0: industry assumption]. If a direct booking at the negotiated rate doesn't record the cost center and receipt, it creates extra work for me.

## What matters to me, in order

1. Faster approvals, before prices go up [E2: INT-900]
2. Little setup and quick to use [E2: INT-900]
3. Bookings that finance doesn't send back [E0]
4. Hotel rates come last. It's nice to have, but it doesn't drive my decision.

The "Core value – do not touch" section is still empty in my profile (from phase 3). I can't say whether this feature touches it.

## Summary
- **Key statements:**
  - My main pain is slow approvals and rising prices, and this feature doesn't solve that [E2: INT-900]
  - I only accept tools with little onboarding [E2: INT-900]
  - Hotel booking is daily work, so I would use it partly if it's built into my search [E0: industry assumption]
  - I have no budget power, so this feature won't make me buy the tool [E0: industry assumption]
  - A missing cost center gets bookings sent back [E0: industry assumption]
- **Strongest objections:**
  - It misses my core pain (approvals)
  - Setup or keeping the rates up to date would be my job, and I dislike long onboarding
  - It has to be faster than my current portals in 5-minute gaps
  - Bookings without a cost center get sent back by finance
- **Missing basis (questions for real customers):**
  - Do companies with 50–500 employees in manufacturing have negotiated hotel rates at all?
  - Who looks after these rates today, and where are they kept?
  - How much of the booking work is hotels compared with trains and flights?
  - Do hotel prices also rise while bookers wait for approval?
  - Do negotiated rates save money compared with the portals, or are they often more expensive?
  - Does using a negotiated rate make approval easier or unnecessary?

---

## test-finance-controller (verbatim)

**My prediction: partly, and mostly indirectly.** I'm not the one booking hotels. The booker is [E0: industry assumption, relationships to other roles]. So I wouldn't use this feature myself day to day. I'd only care whether it affects the work I'm actually measured on.

**Why it could matter to me**
- One of my KPIs is travel cost per employee [E0: industry assumption]. If bookers actually use negotiated rates, that number could go down. But my profile doesn't say whether we even have negotiated hotel rates. I have no basis for that – you should ask real customers.
- A real pain for me is that bookings outside policy are only found after the trip [E0: industry assumption]. This feature helps with that only if the negotiated rate counts as the policy-compliant default, and ideally if anything else is flagged before booking. Just making the rates available doesn't fix my problem.
- Every week I enforce the travel policy and pre-approve costs above a limit [E0: industry assumption]. I'd come into contact with the feature there, through approvals. How often that would be, I don't know.

**Where I'd drop off or stop caring**
1. **No DATEV export or cost-center assignment on these bookings.** My biggest pain is missing receipts and cost centers holding up the month-end close [E0: industry assumption]. I also have little patience for tools without export [E0: industry assumption]. If a hotel booked through this still leaves me chasing the invoice and posting it by hand in DATEV, the feature does nothing for my close. For me, a DATEV export is probably what decides whether I approve the budget at all [E0: unproven assumption].
2. **It speeds up bookings but skips the policy check.** The booker wants fast approvals, while I want every booking checked against policy first [E0: industry assumption]. If "book directly" means going around my approval, I'd push back on it.
3. **Keeping the imported rates up to date.** If the rates are wrong or out of date, bookers will go back to booking elsewhere. I have no basis for that – you should ask real customers.

**Priorities:** The DATEV and cost-center link matters much more to me than lower hotel prices. Booking convenience for bookers means almost nothing to me unless it comes with a policy check.

**Core value:** My profile has no "Core value – do not touch" section filled in yet (it's still marked "from phase 3"), so I can't say whether this feature affects it.

**Caveat:** Every statement here is E0 (0 % E2+). This is a hypothesis, not evidence.

## Summary
- Key statements:
  - I'd use it partly and indirectly. Bookers book; I approve [E0: industry assumption]
  - It could lower travel cost per employee, but only if we have negotiated rates, and I have no basis for that [E0: industry assumption]
  - It only helps with out-of-policy bookings if the check happens before the booking [E0: industry assumption]
  - If there's no DATEV or cost-center link, it does nothing for the month-end close [E0: industry assumption; E0: unproven assumption]
- Strongest objections: "Book directly" could get around my pre-approval. Without DATEV export or cost centers, the effort at month-end stays the same.
- Missing basis (questions for real customers):
  - Do mid-sized manufacturers (50–500 employees) even have negotiated hotel rates?
  - Would direct booking reduce missing receipts, or add to them?
  - Would controllers see a policy check before booking as a condition for approving this?
  - How often do they currently approve hotel bookings?
