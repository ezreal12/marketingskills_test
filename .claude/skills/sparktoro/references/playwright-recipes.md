# SparkToro — Playwright MCP Recipes

All recipes use `mcp__playwright__browser_*` tools with the persistent profile at `/home/siusiu/.playwright-mcp/profile`.
Base URL: `https://sparktoro.com/product/`. Report base: `https://sparktoro.com/product/report/{id}/`.

---

## Prerequisites

- Session is pre-authenticated via the persistent profile — never enter credentials. If `/account/login` appears, stop and ask the user to log in.
- Save snapshots with `browser_snapshot(filename=...)` when content will be cited later; then Grep/Read the file for refs and values.
- Some pages stream data (notably `/social`, and the Overview which loads widgets progressively). If a snapshot shows "Loading…", `browser_wait_for(time=3)` and re-snapshot.
- Most numeric values are in the DOM. Use `browser_take_screenshot` only for chart geometry or sparklines.
- To explore without spending report quota, use the 6 always-free example reports (`references/site-map.md`).

---

## Recipe 0: Recover a locked browser profile

If `browser_navigate` errors with "Browser is already in use … profile", a stale lock exists:
```
1. Remove the singleton lock files in the profile dir:
   rm -f /home/siusiu/.playwright-mcp/profile/SingletonCookie /home/siusiu/.playwright-mcp/profile/SingletonLock
2. Retry browser_navigate.
```

---

## Recipe 1: Read a full report (all tabs)

```
1. browser_navigate("…/product/report/{id}/overview")
2. browser_wait_for(time=3)              # widgets stream in
3. browser_snapshot(filename="overview.md")
   → TAM card, AI Insights, preview widgets (each links to its sub-page)
4. To expand AI Insights:
   browser_click(<"View insights" ref>) → browser_snapshot(filename="ai-insights.md")
   → each card = Finding / Why it matters / Action
5. Walk every sub-page by URL (see site-map.md), snapshotting each:
   demographics/geography, demographics/gender-age, bio-keywords,
   demographics/employment, demographics/education,
   networks, ai, productivity, entertainment, lifestyle, finance, sports, ecommerce,
   websites, websites-gems, press, websites-broad,
   youtube, podcasts, keywords, prompts,
   social, social-gems, reddit/subreddits
```

Sub-tab dropdowns: the Demographics/Platforms/Websites/YouTube/Keywords/Social tab labels are buttons that reveal a sub-menu of links. Click the tab label, then `browser_snapshot(target=<that listitem ref>)` to read the sub-page URLs — or just navigate directly by URL.

---

## Recipe 2: Capture a metric definition (tooltip)

Every column header has an ⓘ icon whose hover text is SparkToro's exact metric definition.
```
1. browser_snapshot(filename="page.md") → find the tooltip-icon ref
   (pattern: a `<table>` header cell = generic → img(sort, cursor) + "Label" text + img(tooltip ref))
2. browser_hover(target=<tooltip img ref>)
3. browser_snapshot(filename="tooltip.md")
4. Grep the file for:  tooltip "
   → the definition appears as a `tooltip "…": …` node
```
Captured definitions are in `references/data-fields.md` (Affinity, Volume, CPC, Volume History, Audience Usage, US Avg Usage, Audience vs US Avg, Traffic, Domain Authority, YouTube Affinity, Avg # of Views, SparkScore).

---

## Recipe 3: Create a new audience report (spends quota)

⚠️ Only run when the user explicitly asks to generate a report (Free plan = 3/period).
```
1. browser_navigate("…/product/audience/new")
2. Ensure "Describe" mode is active (toggle ref).
3. browser_click(<audience textbox ref>) → browser_type("<audience description, ≤500 chars>")
4. browser_select_option(<Location combobox>, ["United States" | "United Kingdom" | "Canada"])
5. browser_click(<"Create Report" ref>)
6. browser_wait_for for the report to build, then snapshot the Overview.
```

---

## Recipe 4: Filter / sort a data table

There are no category dropdowns inside report tables — refinement is by **sorting** and **Chart Customizations**.
```
- Sort: browser_click(<column header sort ref>)  (Affinity / Volume / CPC / Usage / Traffic / DA …)
- Chart Customizations (Platforms): browser_click(<"Chart Customizations" ref>)
    → menu: Show Domain Names · Hide Difference Labels · Presentation Mode · Edit Chart ·
      Sort Chart By: Your Audience Usage | US Average Usage | Usage Difference
- Websites baseline: browser_click(<"Compare Affinity to: {month}" ref>) → pick a month
```

---

## Recipe 5: Export data

```
- Per-table CSV:   browser_click(<"Export .csv" ref>)  → downloads a blob: URL
- Whole report:    Overview → "Export All Data"  /  "Download PDF"
- Demographics:    "Export Demographic Data"
- Prompts modal:   "Copy All" or "Export .csv"
```

---

## Recipe 6: Inspect platform usage history

```
1. browser_navigate("…/report/{id}/networks")  (or ai/productivity/…)
2. browser_snapshot(filename="networks.md")
   → columns: Audience Usage · US Avg Usage · Audience vs US Avg; bar chart with +/-% labels (in DOM)
3. browser_click(<"View History" ref on a row>)
4. browser_snapshot(filename="usage-history.md")
   → "Usage History for {domain}" line chart (12/2024–04/2026); values are axis labels (DOM)
5. browser_click(<modal Close ref>)
```

---

## Recipe 7: AI Prompt Topics → example prompts

```
1. browser_navigate("…/report/{id}/prompts")
2. browser_snapshot(filename="prompts.md")  → Topic · Affinity · "Example Prompts"
3. browser_click(<"Example Prompts" ref on a topic>)
4. browser_snapshot(filename="example-prompts.md")
   → 5 numbered real example prompts + Copy All / Export .csv
5. Close, repeat per topic of interest.
```

---

## Recipe 8: Run a Take Action (spends a credit)

⚠️ Generating spends 1 free-action credit. Opening the form does NOT.
```
1. browser_navigate("…/report/{id}/take-action")
2. browser_snapshot(filename="take-action.md")  → 6 categories, each with action cards
3. browser_click(<a card's "Take Action" ref>) → lands on …/take-action/{slug}
4. browser_snapshot → gate "Use Free Credit (N remaining)"
5. browser_click(<"Use Free Credit" ref>) → unlocks the input form  (counter still N)
6. browser_snapshot(filename="action-form.md") → action-specific fields
7. (Only if the user wants the result) fill fields via browser_select_option / browser_type,
   then browser_click(<form "Take Action" ref>) → AI output  (spends 1 credit)
```

---

## Recipe 9: Build a List

```
1. browser_navigate("…/product/lists")
2. browser_click(<"Create List" ref>)
3. browser_type into "List Name:" → browser_click(<"Create New List" ref>)
4. On any report data table: select rows (checkboxes) → browser_click(<"Add to List" ref>)
   → choose the list (or "Create New")
5. In the list detail, "Get Contact Info" pulls outreach contacts; "Export All Data" exports.
```

---

## Recipe 10: Organize Projects

```
1. browser_navigate("…/product/projects")  (→ /all)
2. browser_click(<"New" ref under My Projects>)
3. Fill Project Name (+ optional Description, Color) → browser_click(<"Create Project" ref>)
4. On the Uncategorized pane: select reports → "Add to Project" dropdown → choose the project.
```

---

## Common Pitfalls

| Pitfall | Correct Approach |
|---|---|
| Generating a report to "look around" | Use the 6 free example reports (`site-map.md`); creating costs quota |
| Spending a Take Action credit by accident | Opening the form is free; only the form's final "Take Action" spends a credit |
| Reading the report-name button as a switcher | It opens the **Rename Report** modal, not a report list |
| Assuming chart values are invisible | gender/age/salary %, platform usage %, affinity scores, +/-% labels are all in the DOM — only sparklines & bar/donut geometry are visual-only |
| `/social` shows "Loading…" | It streams — `browser_wait_for(time=3)` then re-snapshot |
| Using the public `/product` or `/pricing` pages for data | Those are marketing pages; real data is under `/product/report/{id}/…` |
| Looking for `/demographics/bio-keywords` | Bio/Profile Terms is at `/bio-keywords` (NOT under `/demographics/`) |
| Browser "already in use" error | Remove `SingletonCookie`/`SingletonLock` from the profile dir (Recipe 0) |
| Entering credentials | Never — the persistent profile handles auth; if logged out, ask the user |
| Using browsermcp | Playwright MCP only (`mcp__playwright__browser_*`) |
