# Guide: Delta Interview (after launch)

1. **Opening (concrete episode):** "Think of the last time you did [task] with our tool. What went well, and where did it get stuck?"
2. **Current workflow without reference to the tool:** "Describe your workflow for [task], from the moment it lands on your desk until it's done." Note every moment the tool is left.
3. **Direct delta question:** "Where does our tool not fit this workflow? Where do you have to adapt to the tool instead of the other way around?"
4. **Cross-check:** Bring up jumps from step 2 that weren't mentioned in step 3: "You mentioned that you [workaround]. Why?"
5. **Changes:** "Has anything changed on your side since our last conversation, such as team, tools, or policies?"

Duration: 20–30 minutes.

In the notes, mark which workarounds were named in step 3 (unprompted) and which only came up in step 4 (cross-check).

After the interview: put the raw notes into `private/` and run `/new-interview private/<file> delta` (or `churn`), then `/analyze-delta`.
