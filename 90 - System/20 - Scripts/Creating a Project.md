One-time per PowerShell session: load the function
```powershell
. ".\90 - System\03 - Scripts\New-CpdProject.ps1"
New-CpdProject -Area Fun -Name "Fallout 1 - Main Story" -AddToKanban
```

Create a project
```powershell
New-CpdProject -Area Fun -Name "Fallout 1 - Main Story" -AddToKanban
```

Choose the Kanban column
```powershell
New-CpdProject -Area Work -Name "Course - eJPT" -AddToKanban -KanbanColumn "Someday / Backlog"
```

Force a specific number (optional)
```powershell
New-CpdProject -Area Money -Name "Emergency Fund" -Number 10 -AddToKanban
```