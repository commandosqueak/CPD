---
type: dashboard
tags: [cpd, dashboard]
---

# CPD Dashboard — Map

## Jump links (your “big buttons”)
- **Fun:** [[10 - Fun/00 - Hub]] · [[10 - Fun/20 - Kanban/Kanban]] · [[10 - Fun/30 - Projects/00 - Projects Overview]]
- **Health:** [[20 - Health/00 - Hub]] · [[20 - Health/20 - Kanban/Kanban]] · [[20 - Health/30 - Projects/00 - Projects Overview]]
- **Home:** [[30 - Home/00 - Hub]] · [[30 - Home/20 - Kanban/Kanban]] · [[30 - Home/30 - Projects/00 - Projects Overview]]
- **Money:** [[40 - Money/00 - Hub]] · [[40 - Money/20 - Kanban/Kanban]] · [[40 - Money/30 - Projects/00 - Projects Overview]]
- **Relationships:** [[50 - Relationships/00 - Hub]] · [[50 - Relationships/20 - Kanban/Kanban]] · [[50 - Relationships/30 - Projects/00 - Projects Overview]]
- **Work:** [[60 - Work/00 - Hub]] · [[60 - Work/20 - Kanban/Kanban]] · [[60 - Work/30 - Projects/00 - Projects Overview]]
- **Life Ops & Community:** [[70 - Life Ops & Community/00 - Hub]] · [[70 - Life Ops & Community/20 - Kanban/Kanban]] · [[70 - Life Ops & Community/30 - Projects/00 - Projects Overview]]

- **Global board:** [[00 - Dashboard/01 - CPD Kanban]]
- **Timeline index:** [[00 - Dashboard/02 - Timeline]]

---

## The “mind map” view (visual overview)
```mermaid
flowchart TB
  CPD((CPD Vault)) --> DASH[00 - Dashboard]
  CPD --> FUN[10 - Fun]
  CPD --> HEALTH[20 - Health]
  CPD --> HOME[30 - Home]
  CPD --> MONEY[40 - Money]
  CPD --> REL[50 - Relationships]
  CPD --> WORK[60 - Work]
  CPD --> LIFE[70 - Life Ops & Community]
  CPD --> SBOX[80 - Sandbox]
  CPD --> SYS[90 - System]

  DASH --> MM[MindMap]
  DASH --> KB[CPD Kanban]
  DASH --> TL[Timeline]

  FUN --> F_HUB[Hub]
  HEALTH --> H_HUB[Hub]
  HOME --> HO_HUB[Hub]
  MONEY --> M_HUB[Hub]
  REL --> R_HUB[Hub]
  WORK --> W_HUB[Hub]
  LIFE --> L_HUB[Hub]
```

---

## This week (tasks tagged #next)
```tasks
not done
tags include #next
sort by due
sort by priority
```

## Recently edited (handy for “where was I?”)
```dataview
TABLE file.link AS Note, file.folder AS Folder, file.mtime AS Updated
FROM ""
SORT file.mtime DESC
LIMIT 15
```
