# SparkToro — Buttons, Filters, Modals

All controls captured from the live app via Playwright MCP on 2026-06-30.

---

## Global chrome

### Top navigation
SparkToro logo (→ `/`) · Audience Research · Lists · Projects · Help Hub · Account avatar ("S").

### Account avatar menu
Header: account name + email. Items → Billing · Upgrade Plan · Account Settings · User Settings · Switch Accounts · Help Center · Logout. (URLs in `site-map.md`.)

### Report-name button (Rename Report modal)
The button showing the report's name (next to the "Audience Research" H2) opens a modal:
| Element | Detail |
|---|---|
| Heading | "Rename Report" |
| Input | "Report Name" textbox |
| Note | "Changing the name only updates how this report is displayed. It doesn't change the report's content." |
| Buttons | `Cancel` · `Save Changes` |

### Free-report banner (on every report tab)
"Score! You unlocked a free, full report. You can see and export all the data that you'd normally get in a paid SparkToro plan." (dismissable `Close`).

---

## Audience Research (/product/audience/new)

| Control | Function |
|---|---|
| Mode toggle `Describe` / `Import` | Switch creation mode |
| Audience textbox (500 char) | Natural-language audience description |
| Select Location dropdown | United States · United Kingdom · Canada · (disabled) "More regions coming in 2027+" |
| `Create Report` | Generate report — spends 1 report from quota |
| `Your Recent Activities` | Expand prior report list |
| (Import) `Upgrade Your Account` | Agency-plan upsell |
| (Import) `Download Sample CSV` | Sample import file |
| (Import) file picker + `Test Audience` | Validate CSV (test mode on non-Agency plans) |

---

## Report — common per-page controls

| Control | Where | Function |
|---|---|---|
| `Export All Data` | Overview | Export the whole report |
| `Download PDF` | Overview | PDF of the report |
| `Export Demographic Data` | each Demographics page | CSV of that page's charts |
| `Export .csv` | Platforms, Websites, YouTube, Podcasts, Keywords, Prompts, Social, Reddit, Bio Keywords | CSV download (served as a `blob:` URL) |
| `Add to List` | every data table | Add selected rows to a List (dropdown — see below) |
| `Add To Graph` | Platforms, Websites | Plot selected rows together on the page chart |
| `Select All` checkbox | every data table | Select all rows |
| `View History` | Platforms rows, Websites rows | Open a usage/affinity-over-time modal |
| `Chart Customizations` | Platforms, YouTube, Podcasts, Keywords | Chart options menu (see below) |
| `Intro Video` | Keywords | Open an intro video |
| Column header ⓘ | every metric column | Hover → metric definition tooltip (see `data-fields.md`) |
| Column header (sort) | Affinity/Volume/CPC/Usage/etc. | Click to sort the table |
| `Take Action` | Overview + tab bar | Go to the Take Action generator |

### `Add to List` dropdown
Opens a menu listing `Create New` plus any existing lists. (With no lists yet, only `Create New` is shown.)

### `Chart Customizations` menu (Platforms)
| Item | Effect |
|---|---|
| Show Domain Names | Toggle domain labels on the bar chart |
| Hide Difference Labels | Toggle the +/-% labels |
| Presentation Mode | Enlarge chart for presenting |
| Edit Chart | Edit which rows are charted |
| **Sort Chart By:** | heading |
| → Your Audience Usage | Sort bars by audience usage |
| → US Average Usage | Sort bars by US average |
| → Usage Difference | Sort bars by the difference |

### `View History` modal (Platforms)
"Usage History" → "Usage History for {domain}" line chart of usage % over months (observed 12/2024–04/2026). `Close` to dismiss.

### Websites: `Compare Affinity to:` selector
A month button (e.g. "Mar 2026") sets the baseline for the "Change in Affinity from {YYYY-MM}" column and the affinity line chart comparison.

### `Example Prompts` modal (AI Prompt Topics)
Per-topic button → modal: topic title + "Examples of prompts around this topic users are likely to use in AI tools" + 5 numbered example prompts (clickable) + `Copy All` · `Export .csv` · `Close`.

---

## Take Action (/take-action)

| Control | Function |
|---|---|
| Categories sidebar | Jump to one of 6 categories (Branding & Positioning, Content Creation, CRO, Social Media Marketing, PR & Media Outreach, Search Engine & AI Tool Visibility) |
| `Search actions…` textbox | Filter actions by text |
| Previous Actions / `View All Previous Actions` | Re-open earlier generations |
| `Learn More About Take Action` | Help link |
| Star icon (per action) | Add/remove from **My Favorites** |
| `Take Action` (per action card) | Open that action's detail page |
| `Use Free Credit (N remaining)` | Unlock the action's input form (does NOT spend a credit) |
| Action input form fields | Action-specific dropdowns/text (see `data-fields.md` example) |
| `Take Action` (form submit) | Generate the AI result — **spends 1 free-action credit** |

---

## Lists (/product/lists)

| Control | Function |
|---|---|
| `Create List` | Open "New List" modal |
| (modal) "List Name:" + `Create New List` | Name and create the list |
| `Get Contact Info` (in list detail) | Pull outreach contacts for a website/publication |
| `Export All Data` (in list detail) | Export the whole list |
| `Add to List` / `Remove from List` | Manage list membership |

## Projects (/product/projects)

| Control | Function |
|---|---|
| `Create New Report` | Go to Audience Research |
| `New` (My Projects) | Open "Create New Project" modal |
| (modal) Project Name + Description (optional) + Project Color + `Create Project` | Create the project (Create disabled until a name is entered) |
| `Add to Project` (dropdown) | Assign a report to a project |
| `Rename` | Rename the project |
| Delete (trash icon) | Delete the project |
| `Filter by report name…` | Filter reports in the pane |

---

## Plan / quota indicators

| Indicator | Reads |
|---|---|
| Report quota | "SparkToro Free \| Reports remaining until {date}: 3 of 3" |
| Take Action credits | "You have N free Actions remaining" |
| Import gate | "Upgrade to our Agency plan to gain access to this feature." |
| Pricing (`/pricing`) | Free $0 · Personal $38 · Business $112 · Agency $225 (USD/mo, annual billing); reports/mo 3 · 4 · 25 · 250. Full table in `data-fields.md`. |
