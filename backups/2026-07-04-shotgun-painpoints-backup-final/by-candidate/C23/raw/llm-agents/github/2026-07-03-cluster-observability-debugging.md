# Cluster: Multi-agent observability / debugging visibility gap

Accessed: 2026-07-03 via WebFetch

1. crewAIInc/crewAI#5817 — "Add --verbose flag for per-step agent execution tracing"
   Author: fuleinist. Created 2026-05-15. State: open. 2 comments.
   Quote: "Debugging complex multi-agent workflows is difficult without visibility into
   individual agent reasoning steps." Requests structured logging of active agent, task
   assignment, tool calls (sanitized in/out), handoff events — to avoid manual print-statement
   debugging and trace unexpected agent loops.
   URL: https://github.com/crewAIInc/crewAI/issues/5817
   Vendor flag: NO (no product promoted)

2. microsoft/autogen#2423 — "Observability of agents' actions taken, tools used, and data
   [accessed]"
   Author: henry-zhang-bohan. Created 2024-04-17 (오래됨/stale, but same theme resurfaces in
   crewAI#5817/#6063 2026 — still valid pattern).
   Quote: "As a human 'manager' of the agents, I want to treat them like new hires and be
   shown the work, step by step." Wants agent actions/tools/data synthesized into plain
   human language for non-technical stakeholders (enterprise/high-stakes use case).
   URL: https://github.com/microsoft/autogen/issues/2423
   Vendor flag: NO

3. langchain-ai/langgraph#5790 — "`langgraph dev` Ignores Checkpointer Configuration, Forcing
   In-Memory Storage"
   Author: Lambdua. Created 2025-08-01 (오래됨 by >12mo cutoff but only ~11mo, borderline —
   treat as recent). State: closed. 11 comments.
   Quote: configured AsyncSqliteSaver ignored; logs show "Using langgraph_runtime_inmem" /
   "Starting In-Memory runtime"; checkpoint.db stays empty; state lost on restart despite
   explicit `builder.compile(checkpointer=checkpointer)`.
   URL: https://github.com/langchain-ai/langgraph/issues/5790
   Vendor flag: NO
   Relevance: production-deployment friction / dev-vs-prod parity gap in persistence layer.

## Assessment
"Lack of built-in structured observability/tracing for multi-agent execution (who did what,
why, in what order) — developers resort to print statements or third-party tracing" is a
recurring theme across crewAI (2026-05, #5817) and autogen (2024-04, #2423, still echoed by
2026 crewAI issues #6063/#5155 vendor pitches targeting the same gap). ≥2 independent
non-vendor DPs. This is exactly the kind of gap that spawned 3 separate vendor tools
(LoopHalter, compression-monitor, causal-memory-layer) seen in the infinite-loop cluster —
strong signal of unmet demand for an observability/tracing layer, but also crowding risk.
