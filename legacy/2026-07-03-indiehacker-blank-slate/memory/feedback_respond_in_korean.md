---
name: feedback-respond-in-korean
description: "User expects responses in Korean, not English, for this project"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 43657d37-2ef1-48fb-8bbd-d6faa3da2f70
---

Respond to the user in Korean by default in this project, not English.

**Why:** User asked "답변이 영어로 오는데 왜그런건가요?" (why are you answering in English?) after I gave a narrative explanation in English. CLAUDE.md, all session/synthesis files, and the user's own messages in this repo are in Korean — English prose was an unprompted default, not a deliberate choice.

**How to apply:** Write all conversational/narrative text (explanations, summaries, status updates) in Korean for this project. Structured artifacts that are inherently bilingual (code, file paths, ET indicator names like "Growth/Speed/Volatility") can keep English terms inline, matching the style already used in CLAUDE.md and prior synthesis files (mixed Korean prose with English technical terms). AskUserQuestion tool options were already being written in Korean — keep doing that too.
