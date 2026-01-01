---
type: inbox
created: <% tp.date.now("YYYY-MM-DD") %>
tags: [inbox]
---

# Inbox

Brain dump here first. Organise later. No guilt, no drama.

## Quick capture
- [ ] #inbox 

---

## Inbox tasks (all areas)
```tasks
not done
tags include #inbox
sort by due
sort by priority
```

## Next actions (all areas)
```tasks
not done
tags include #next
sort by due
sort by priority
```

## Waiting / blocked (all areas)
```tasks
not done
(tags include #waiting) OR (tags include #blocked)
sort by due
sort by priority
```

## Someday (all areas)
```tasks
not done
tags include #someday
sort by due
sort by priority
```

---

## Recently edited notes
```dataview
TABLE file.link AS Note, file.folder AS Folder, file.mtime AS Updated
FROM ""
SORT file.mtime DESC
LIMIT 20
```

## Recently created notes
```dataview
TABLE file.link AS Note, file.folder AS Folder, file.ctime AS Created
FROM ""
SORT file.ctime DESC
LIMIT 20
```
