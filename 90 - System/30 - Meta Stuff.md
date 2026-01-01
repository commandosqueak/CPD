---
type: meta
created: <% tp.date.now("YYYY-MM-DD") %>
tags: [meta, rules, conventions]
---

# Vault Operating Manual (Meta Stuff)

This file explains how the CPD vault is organised and how to use it without overthinking.

---

## The areas (alphabetical)
1. Fun  
2. Health  
3. Home  
4. Money  
5. Relationships  
6. Work  
7. Life Ops & Community (optional)

---

## What goes where (filing rules)

### Task
A single action (usually fits on a Kanban card).  
Examples: “Book dentist”, “Print return label”, “Email manager”.

### Project
Anything that takes **multiple sessions** or needs notes/checklists/resources.  
Lives in: `30 - Projects/<Project Name>/`  
Standard files:
- `00 - Overview.md`
- `10 - Checklist.md`
- `20 - Notes.md`
- `30 - Retro.md`

### Reference
Evergreen info that doesn’t “move”.  
Lives in: `50 - Reference/`

### Logs / Reviews
Periodic reflection notes (weekly / quarterly / yearly).  
Lives in: `40 - Logs/`

---

## Naming conventions

### Weeks
- `Week 01` … `Week 52` (zero-padded for sorting)

### Quarters
- `Q1 - 2026` … `Q4 - 2030`

### Project folders
- Numbered in tens for easy inserts: `10 -`, `20 -`, `30 -` etc.
- Keep names human: `20 - Course - eJPT`, `30 - Fallout 1 - Main Story`

---

## Tags (use these everywhere)

- `#inbox` — captured but not sorted yet
- `#next` — next action you intend to do
- `#waiting` — waiting on someone/something
- `#blocked` — cannot proceed (needs unblocking)
- `#someday` — not now, but keep it
- `#project` — optional; projects already live in project folders

Rule: tags are for **status**, not for category (category is folders).

---

## Kanban rules

- Area Kanban is the “truth” for that area.
- Global CPD Kanban is for **links/spotlights**, not every single task.
- Keep “Doing” small (3-ish items max) or chaos wins.

Suggested columns:
- Backlog
- This week
- Doing
- Waiting / Blocked
- Done
- Icebox / Someday

---

## Review cadence (recommended)

### Weekly (10–15 min)
- Wins
- What sucked
- Lessons
- Next 3 actions

### Quarterly (20–45 min)
- Review priorities
- Kill or pause dead projects
- Pick the next Top 3

### Yearly (60–90 min)
- What changed?
- What worked?
- What’s next?

---

## Dashboards

- MindMap: quick navigation + overview
- CPD Kanban: global spotlight board
- Timeline: Dataview indexes of goals/priorities/reviews
- Inbox: capture + task queries + recent notes

---

## Plugin configuration notes

### Templater
- Templates folder: `90 - System/00 - Templates`
- User scripts folder: `90 - System/20 - Scripts/Templater` (recommended)

### Scripts
- PowerShell tools live in: `90 - System/20 - Scripts`

---

## Git notes

Avoid committing Obsidian local state:
- `.obsidian/workspace.json`
- `.obsidian/cache/`
- `.trash/`

---

## Change log (optional)
### <% tp.date.now("YYYY-MM-DD") %>
- Created the vault operating manual.
