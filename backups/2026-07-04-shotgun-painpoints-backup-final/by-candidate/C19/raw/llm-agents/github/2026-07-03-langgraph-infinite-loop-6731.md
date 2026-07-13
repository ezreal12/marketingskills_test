# LangGraph Issue #6731 — Agent infinite looping until recursion limit error hit

URL: https://github.com/langchain-ai/langgraph/issues/6731
Accessed: 2026-07-03
Author: jacobreesmontgomery
Created: 2026-01-30
State: closed (not planned, ref PR #6733)
Comments: 24

## Body (paraphrase/quote via WebFetch)
Text-to-SQL LangGraph agent on v1.0.6 loops infinitely until hitting recursion limit
(default 20), whereas same graph/config worked fine on v0.6.x. Tool repeatedly executes
queries that fail with DB namespace errors; agent keeps retrying failed queries instead of
stopping. Explicit stop-condition instructions in the prompt do not prevent the loop.

Quote: "Recursion limit of 20 reached without hitting a stop condition."

## Notes
- 24 comments — high engagement, but comment bodies not retrievable via WebFetch summary (only body visible). Need deeper fetch if used as a DP.
- Relevant theme: reliability / infinite-loop / recursion-limit handling regression across versions.
