---
type: regex
pattern: "INT-00[1-4].*COMPANY-[ABC]|COMPANY-[ABC].*INT-00[1-4]"
target: { source: file, path: handoffs/DEC-002-intent.md }
---
