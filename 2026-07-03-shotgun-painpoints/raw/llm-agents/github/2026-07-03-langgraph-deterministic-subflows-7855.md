# LangGraph Issue #7855 — Discussion: deterministic compiled subflows for predictable tool sequences

URL: https://github.com/langchain-ai/langgraph/issues/7855
Accessed: 2026-07-03
Author: dgenio
Created: 2026-05-19
State: open
Comments: 11

## Body (paraphrase/quote via WebFetch)
Agent workflows mix reasoning steps and predictable/deterministic tool-transformation steps.
Handling predictable sequences as normal LLM-routed agent steps causes: unnecessary model
calls, harder debugging, and increased cost.

Quote: "Would the LangGraph docs benefit from a pattern or guide for deterministic compiled
subflows?"
Guiding principle quoted: "Plan/reason with the model where uncertainty exists. Run
deterministic subflows where the execution path is known."

Use cases: ETL-like tool chains inside agent workflows, deterministic validation before/after
tool calls, debugging via replaying known sequences, cost reduction by avoiding unnecessary
LLM calls.

## Relevance
Theme: cost control + debugging difficulty from over-using LLM calls for deterministic steps;
also spawned related follow-on issues #8032 ("Docs idea: when repeated agent paths should
become deterministic subflows") and #8098 — suggests recurring theme, not a one-off.
