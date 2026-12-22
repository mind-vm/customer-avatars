# Panel: Auto-approval for trips under 500 EUR

- Date: 2026-09-26
- Type: /panel (runs per role: 1)
- Task: "Should trips under 500 EUR be approved automatically, without a manager or finance check?"
- Roles and profile versions:
  - test-travel-booker – Version 1, as of 2026-09-26, maturity 20 % E2+ (TEST PROFILE)
  - test-finance-controller – Version 1, as of 2026-09-26, maturity 0 % E2+ (TEST PROFILE)

> Avatar statements are hypotheses, not customer evidence. Nothing in this file goes into the signal log.

## Answers (verbatim)

### test-travel-booker – run 1

From where I sit as the travel booker: yes, I want this. It goes straight at my biggest pain. But I don't get to decide it, and I can see ways it would go wrong.

**Why I'd want it**
- My worst problem is waiting for approval. It takes days, and prices go up while I wait. "By the time the boss says yes, the cheap train is gone." [E2: INT-900]
- Every week I chase missing approvals so I can book before prices rise [E2: INT-900]. If routine trips didn't need approval, a lot of that chasing would stop.
- I book in 5-minute gaps between other work [E0: industry assumption]. When I have to wait for an email approval, the booking stays open, and I have to come back to it later.

**Where I'm doubtful**
1. **It's not my decision.** I have no say over the tool budget. All I can do is suggest things to the office manager [E0: industry assumption]. A rule that skips the manager's and finance's check would have to be signed off by them. How much I like it doesn't settle anything.
2. **Finance could still send bookings back.** The finance controller needs receipts and cost centers, and returns bookings that have no cost center [E0: industry assumption]. If auto-approval skips that check, I'd get the rework afterwards. That's worse than waiting beforehand, because the trip is already booked. For me, auto-approval only works if the cost center is still required when I book.
3. **Is 500 EUR the right limit?** My profile says nothing about what trips usually cost in our segment (manufacturing, 50–500 employees). I have no basis for that – you should ask real customers. It's the same for "without a manager check". I don't know if managers in companies like ours would give that up. You'd have to ask them.
4. **Policy compliance.** Nobody reads the travel policy PDF [E0: industry assumption]. If trips under 500 EUR go through without anyone checking them, someone still has to make sure they follow the policy. Otherwise the blame lands on me later.
5. **Would I switch tools for this?** That I'd move to a single booking tool if it saved me time on approvals is still an untested assumption [E0]. This feature is exactly the kind of thing it depends on, but nobody has shown it's true yet.

**What matters most to me**
1. Faster approvals, so prices don't go up while I wait (by far the most important).
2. No rework from finance afterwards.
3. Not much setup. I don't like long onboarding [E2: INT-900].

I don't care whether the limit is exactly 500 or some other number, as long as most of my routine trips fall under it. And I don't need finance to see every booking in real time.

**Core value:** My profile doesn't have a core value section yet (it comes in phase 3), so I can't say whether this touches one.

#### Summary
- Key statements:
  - Approval delays are my worst pain, and prices rise while I wait. [E2: INT-900]
  - Chasing approvals is a weekly job. [E2: INT-900]
  - I book in short 5-minute gaps. [E0: industry assumption]
  - I can't decide on tools, only suggest them. [E0: industry assumption]
  - Finance sends back bookings with no cost center. [E0: industry assumption]
  - I dislike long onboarding. [E2: INT-900]
- Strongest objections:
  - I'm not the decision-maker. The manager and finance have to accept giving up control.
  - Skipping the finance check could turn into rework after booking, unless the cost center is still enforced.
  - No one checks policy compliance for trips under the limit.
  - Whether I'd switch tools for this is still an untested E0 assumption.
- Missing basis (questions for real customers):
  - What do typical trips cost in manufacturing firms with 50–500 employees? Is 500 EUR a useful limit?
  - Would managers and finance controllers accept trips being approved automatically without their check?
  - How much money is actually lost to price rises during the approval wait?
  - Does auto-approval save enough time to justify switching tools?

### test-finance-controller – run 1

I'm skeptical, and I wouldn't approve it the way you've phrased it. If you mean "no check at all," then no.

**What matters most to me**

My main job here is enforcing the travel policy and pre-approving costs above a limit. I do that every week [E0: industry assumption]. One of my worst problems is that bookings outside policy only turn up after the trip [E0: industry assumption]. Auto-approving everything under 500 EUR with no check would make that problem worse. For small trips I'd lose the check entirely, and I'd only see a violation at reconciliation, if I see it at all.

**Where I could see it working**

The profile does say "above a limit" [E0: industry assumption]. So a threshold is familiar to me. What I object to is skipping the check, not having a threshold. I'd consider it only if:
- The system still checks each booking against the policy rules automatically, and a trip under 500 EUR that breaks policy isn't approved.
- I set the limit myself, not a fixed 500 EUR from you.
- Every auto-approved trip shows up in a list I can filter and export. I have little patience for tools without export [E0: industry assumption].

**What I care about more than approval speed**

The travel booker wants fast approvals. I want every booking checked against policy first [E0: industry assumption]. This feature serves the booker, not me. What would actually help me is if auto-approved trips arrived with a cost center already assigned and flowed into the DATEV export. Missing receipts and cost centers are what delay my month-end close [E0: industry assumption]. If auto-approval creates bookings with no cost center, I'm worse off.

**Budget risk**

I co-decide on software budget with the managing director [E0: industry assumption]. If this feature is on by default and I can't limit it, it hurts my trust in the tool. Whether that alone would stop a purchase, I have no basis for that – you should ask real customers. The only thing we've flagged as critical for purchase is the DATEV export [E0], and that's unproven too.

**What I don't know**

- Whether 500 EUR is a sensible amount for manufacturing firms with 50–500 employees: I have no basis for that – you should ask real customers.
- How many trips fall under that amount, and how much approval time it would save: I have no basis for that – you should ask real customers.
- Whether our auditors would accept auto-approval without a person signing off: audit findings are one of my KPIs [E0: industry assumption], but I have no basis for how auditors actually judge this – you should ask real customers.

The "Core value – do not touch" section is still empty (phase 3), so I can't say whether this feature touches it.

Everything in my profile is E0, so treat all of this as a hypothesis, not customer evidence.

#### Summary
- Key statements:
  - Pre-approving costs above a limit is a weekly job for me [E0: industry assumption]
  - Bookings outside policy are only discovered after the trip, and this feature would make that worse [E0: industry assumption]
  - Missing receipts and cost centers delay month-end close, so auto-approved trips still need a cost center and must go into the export [E0: industry assumption]
  - The booker wants speed, I want a policy check first, so this feature mainly serves the booker [E0: industry assumption]
  - Little patience for tools without export, so auto-approved trips must be listed and exportable [E0: industry assumption]
  - I co-decide on software budget [E0: industry assumption]
- Strongest objections:
  - Dropping the policy check entirely goes against my main job
  - Finance must set the limit, not the vendor
  - Auto-approved bookings without a cost center make month-end close worse
  - It may cause audit findings
- Missing basis (questions for real customers):
  - What threshold do controllers in manufacturing firms with 50–500 employees actually use, and is 500 EUR realistic?
  - What share of trips falls under the threshold, and how much approval time would be saved?
  - Do auditors accept auto-approval without a person signing off?
  - Would "auto-approval only if an automatic policy check passes" be acceptable to finance?
  - Would auto-approval on by default affect the buying decision?

## Panel summary

### Consensus
- A threshold below which trips skip manual approval is not rejected in principle. The booker wants it; the controller already works with an approval limit and objects to dropping the *check*, not to the threshold.
- Auto-approved bookings must still carry a **cost center**. Otherwise the booker gets rework afterwards and the controller's month-end close gets worse (booker: [E0: industry assumption]; controller: [E0: industry assumption]).
- **Policy compliance** must still be ensured for trips under the limit (booker: fears blame [E0]; controller: violations only surface after the trip [E0]).
- Neither role can judge whether 500 EUR is the right amount for the segment.

### Conflicts between roles
- **Speed vs. control.** Booker: approval delays are the worst pain, prices rise while waiting [E2: INT-900], weekly chasing [E2: INT-900]. Controller: wants every booking checked against policy first [E0: industry assumption]; out-of-policy bookings are only discovered after the trip [E0: industry assumption]. Both profiles already name this tension in "Relationships to other roles" [E0].
- **Who decides.** The booker has no decision power over tools [E0]; the controller co-decides on budget [E0] and wants to set the limit itself. The role that benefits is not the role that buys.
- Note the evidence asymmetry: the booker's side rests partly on E2 (single interview), the controller's side entirely on E0.

### Strongest objections
- **test-travel-booker:** Not the decision-maker; skipping the finance check shifts rework to after booking unless cost center is enforced; no one checks policy compliance under the limit.
- **test-finance-controller:** Dropping the policy check contradicts the core job; the vendor must not fix the limit; auto-approved trips without cost center worsen month-end close; risk of audit findings.

### Core value touched
- None flagged. Both profiles' "Core value – do not touch" sections are still empty (phase 3).

### Missing basis (questions for real customers)
- **test-travel-booker:** Typical trip costs in manufacturing firms with 50–500 employees; would managers/finance accept giving up the check; how much money is lost to price rises while waiting; is the time saved enough to switch tools.
- **test-finance-controller:** Which thresholds controllers actually use; share of trips under the threshold; do auditors accept auto-approval without a human sign-off; is "auto-approve only if the automatic policy check passes" acceptable; does auto-approval on by default affect the buying decision.
