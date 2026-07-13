# Cluster: Multi-agent handoff loses context / routing reverts to wrong agent

Accessed: 2026-07-03 via WebFetch

1. langchain-ai/langgraph#6064 — "Sub Agent sends back to starting agent after handoff even
   if it is waiting on further response"
   Author: CaetLearn (Caet-pip). Created 2025-09-02. State: open. 9 comments.
   Problem: when a sub-agent (Flow A) asks the user for verification data mid-task,
   subsequent user input gets routed back to the Mediator/starting agent instead of staying
   with Flow A — causing Flow A to restart from step one and lose context. Root cause: system
   doesn't track which agent is "active/waiting for user input."
   URL: https://github.com/langchain-ai/langgraph/issues/6064
   Vendor flag: NO

2. microsoft/autogen#7036 — "Human-in-the-Loop with `MagenticOneGroupChat` loses context
   after handoff to user"
   Author: utkarsh-alpuria. Created 2025-09-18. State: open. 6 comments.
   Problem: with MagenticOneGroupChat, after handing off to a human and receiving a reply,
   the orchestrator restarts its planning phase and treats the reply as a brand-new request
   (context lost) — whereas the same pattern works fine with RoundRobinGroupChat. Reporter
   explicitly compares the two group-chat types to isolate the bug.
   URL: https://github.com/microsoft/autogen/issues/7036
   Vendor flag: NO

## Assessment
Two independent, non-vendor, genuine bug reports (from unrelated repos/frameworks, ~2 weeks
apart, Sep 2025) describing the SAME structural gap: frameworks do not reliably preserve
"who is waiting for what" state across a human-in-the-loop or sub-agent handoff boundary,
causing context loss / restart-from-scratch behavior. Meets ≥2 independent source bar.
Dated 2025-09 — within 12mo of 2026-07-03 cutoff (오래됨 borderline, ~10 months old, still
counts as recent/최신 by Rule 3's 12-month window) but no confirmation these are fixed in
current versions — flagged as GAP (need to check if resolved in latest releases before
treating as still-open opportunity).
