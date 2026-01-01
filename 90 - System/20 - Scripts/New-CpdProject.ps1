<#
New-CpdProject.ps1
Creates a new project folder inside a CPD area and copies template files from:
  <Area>\30 - Projects\90 - Template\

Template files expected (required):
  - 00 - Overview.md
  - 10 - Checklist.md
  - 20 - Notes.md

Retro support:
  - If 30 - Retro.md exists in the template folder, it will be copied.
  - Otherwise, a Retro note will be generated automatically.

Optional:
  - Adds a checkbox link to the project's Overview into the area's Kanban board.

Usage (run from vault root):
  . ".\90 - System\03 - Scripts\New-CpdProject.ps1"
  New-CpdProject -Area Fun -Name "Fallout 1 - Main Story" -AddToKanban
  New-CpdProject -Area Work -Name "Course - eJPT" -AddToKanban -KanbanColumn "Someday / Backlog"
#>

function Resolve-CpdAreaFolder {
  param(
    [Parameter(Mandatory)][string]$Area
  )

  # If user already passed "10 - Fun" style, just use it
  if ($Area -match '^\d+\s*-\s*') { return $Area }

  $map = @{
    "fun"                    = "10 - Fun"
    "health"                 = "20 - Health"
    "home"                   = "30 - Home"
    "money"                  = "40 - Money"
    "relationships"          = "50 - Relationships"
    "work"                   = "60 - Work"
    "life"                   = "70 - Life Ops & Community"
    "lifeops"                = "70 - Life Ops & Community"
    "life ops"               = "70 - Life Ops & Community"
    "community"              = "70 - Life Ops & Community"
    "life ops & community"   = "70 - Life Ops & Community"
    "life ops and community" = "70 - Life Ops & Community"
  }

  $key = $Area.Trim().ToLower()
  if ($map.ContainsKey($key)) { return $map[$key] }

  throw "Unknown Area '$Area'. Use Fun/Health/Home/Money/Relationships/Work/LifeOps or pass the full folder name like '10 - Fun'."
}

function Get-NextProjectNumber {
  param(
    [Parameter(Mandatory)][string]$ProjectsRoot
  )

  # Look for folders like "10 - Something", ignore "90 - Template"
  $nums = Get-ChildItem -LiteralPath $ProjectsRoot -Directory -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -match '^(\d+)\s*-\s*' -and $_.Name -notmatch '^90\s*-\s*Template$' } |
    ForEach-Object { [int]($Matches[1]) }

  if (-not $nums) { return 10 }
  return (($nums | Measure-Object -Maximum).Maximum + 10)
}

function Sanitize-Name {
  param([Parameter(Mandatory)][string]$Name)
  # Replace invalid Windows filename chars with hyphen
  $bad = [Regex]::Escape([string]::Join('', [IO.Path]::GetInvalidFileNameChars()))
  return ($Name -replace "[$bad]", "-").Trim()
}

function Add-ToKanban {
  param(
    [Parameter(Mandatory)][string]$KanbanPath,
    [Parameter(Mandatory)][string]$ProjectLinkLine,
    [ValidateSet("Now","Next","Waiting / Blocked","Someday / Backlog")]
    [string]$Column = "Next"
  )

  if (-not (Test-Path -LiteralPath $KanbanPath)) {
    Write-Warning "Kanban file not found: $KanbanPath (skipping Kanban insert)"
    return
  }

  $raw = Get-Content -LiteralPath $KanbanPath -Raw

  # Insert inside a ```kanban block under the chosen column header (first match only)
  $pattern = "(?s)(```kanban.*?\n##\s+$([Regex]::Escape($Column))\s*\n)"
  if ($raw -match $pattern) {
    $raw = [Regex]::Replace($raw, $pattern, "`$1$ProjectLinkLine`n", 1)
    Set-Content -LiteralPath $KanbanPath -Value $raw -NoNewline
    return
  }

  # Fallback: append at end
  Add-Content -LiteralPath $KanbanPath -Value "`n$ProjectLinkLine"
}

function New-CpdProject {
  [CmdletBinding()]
  param(
    [Parameter(Mandatory)][string]$Area,
    [Parameter(Mandatory)][string]$Name,

    # Run from vault root by default
    [string]$VaultRoot = (Get-Location).Path,

    # Optional: force a specific number like 40 (folder becomes "40 - Name")
    [int]$Number,

    # Optional: add a checkbox link into the area's Kanban
    [switch]$AddToKanban,

    # Which Kanban column to insert into (if AddToKanban is set)
    [ValidateSet("Now","Next","Waiting / Blocked","Someday / Backlog")]
    [string]$KanbanColumn = "Next"
  )

  $areaFolder = Resolve-CpdAreaFolder -Area $Area

  $projectsRoot = Join-Path $VaultRoot (Join-Path $areaFolder "30 - Projects")
  if (-not (Test-Path -LiteralPath $projectsRoot)) {
    throw "Projects root not found: $projectsRoot"
  }

  $templateRoot = Join-Path $projectsRoot "90 - Template"
  if (-not (Test-Path -LiteralPath $templateRoot)) {
    throw "Template folder not found: $templateRoot`nExpected: <Area>\30 - Projects\90 - Template\"
  }

  $safeName = Sanitize-Name -Name $Name

  $n = if ($PSBoundParameters.ContainsKey('Number')) { $Number } else { Get-NextProjectNumber -ProjectsRoot $projectsRoot }
  $folderName = ("{0:00} - {1}" -f $n, $safeName)
  $projectPath = Join-Path $projectsRoot $folderName

  if (Test-Path -LiteralPath $projectPath) {
    throw "Project folder already exists: $projectPath"
  }

  New-Item -ItemType Directory -Path $projectPath | Out-Null

  # Copy required template files
  $required = @("00 - Overview.md","10 - Checklist.md","20 - Notes.md")
  foreach ($f in $required) {
    $src = Join-Path $templateRoot $f
    if (-not (Test-Path -LiteralPath $src)) {
      throw "Missing required template file: $src"
    }
    Copy-Item -LiteralPath $src -Destination (Join-Path $projectPath $f)
  }

  # Retro: copy if template exists, else generate
  $retroTemplate = Join-Path $templateRoot "30 - Retro.md"
  $retroPath     = Join-Path $projectPath "30 - Retro.md"

  if (Test-Path -LiteralPath $retroTemplate) {
    Copy-Item -LiteralPath $retroTemplate -Destination $retroPath

    # Fill simple placeholders if present
    $txt = Get-Content -LiteralPath $retroPath -Raw
    $txt = $txt -replace '\{\{PROJECT\}\}', $safeName
    $txt = $txt -replace '\{\{AREA\}\}', ($areaFolder -replace '^\d+\s*-\s*','')
    $txt = $txt -replace '\{\{DATE\}\}', (Get-Date -Format "yyyy-MM-dd")
    Set-Content -LiteralPath $retroPath -Value $txt -NoNewline
  }
  else {
@"
---
type: retro
area: $($areaFolder -replace '^\d+\s*-\s*','')
project: "$safeName"
created: $(Get-Date -Format "yyyy-MM-dd")
tags: [project, retro]
---

# $safeName — Retro

## What went well
- 

## What didn’t
- 

## What I’d do differently next time
- 

## What to keep (systems that worked)
- 

## Next project idea (optional)
- 
"@ | Set-Content -LiteralPath $retroPath -NoNewline
  }

  # Optionally add to Kanban
  if ($AddToKanban) {
    $kanbanPath = Join-Path $VaultRoot (Join-Path $areaFolder "20 - Kanban\Kanban.md")

    # Link to the Overview note (use forward slashes for Obsidian friendliness)
    $relLink = "$areaFolder/30 - Projects/$folderName/00 - Overview"
    $line = "- [ ] [[${relLink}|$safeName]]"

    Add-ToKanban -KanbanPath $kanbanPath -ProjectLinkLine $line -Column $KanbanColumn
  }

  Write-Host "Created project: $projectPath"
  if ($AddToKanban) { Write-Host "Added to Kanban ($KanbanColumn): $areaFolder\20 - Kanban\Kanban.md" }
}

# Export function if dot-sourcing
Set-Alias -Name newcpd -Value New-CpdProject -Option AllScope -ErrorAction SilentlyContinue
