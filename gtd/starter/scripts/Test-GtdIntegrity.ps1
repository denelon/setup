#requires -Version 7.0

[CmdletBinding()]
param(
    [string]$RepositoryRoot = (Split-Path $PSScriptRoot -Parent)
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
$failures = [System.Collections.Generic.List[string]]::new()

function Add-Failure {
    param(
        [Parameter(Mandatory)][string]$Rule,
        [Parameter(Mandatory)][string]$Location,
        [Parameter(Mandatory)][string]$Message
    )

    $failures.Add("[$Rule] ${Location}: $Message")
}

function Get-RelativePath {
    param([Parameter(Mandatory)][string]$Path)

    [IO.Path]::GetRelativePath($RepositoryRoot, $Path).Replace("\", "/")
}

function Get-RegisteredPaths {
    $registryPath = Join-Path $RepositoryRoot "todos\sources.yml"
    $results = @()

    foreach ($line in Get-Content $registryPath) {
        if ($line -notmatch '^\s+path:\s+(?<path>.+?)\s*$') {
            continue
        }

        $registered = $Matches.path.Trim()
        if ($registered.Contains("*")) {
            $results += @(
                Get-ChildItem (Join-Path $RepositoryRoot $registered) `
                    -File `
                    -ErrorAction SilentlyContinue |
                    Select-Object -ExpandProperty FullName
            )
        } else {
            $results += Join-Path $RepositoryRoot $registered
        }
    }

    @($results | Sort-Object -Unique)
}

function Get-StableItems {
    param([Parameter(Mandatory)][string]$Path)

    if (-not (Test-Path $Path)) {
        return @()
    }

    $results = @()
    $lineNumber = 0

    foreach ($line in Get-Content $Path) {
        $lineNumber++
        if ($line -match '^\s*-\s+\[(?<state>[ xX])\]\s+`(?<id>[^`]+)`') {
            $results += [pscustomobject]@{
                Id = $Matches.id
                State = $Matches.state
                Path = Get-RelativePath $Path
                Line = $lineNumber
            }
        }
    }

    $results
}

$requiredPaths = @(
    "inbox.md",
    "next-actions.md",
    "waiting-for.md",
    "someday-maybe.md",
    "projects\index.md",
    "reviews\README.md",
    "reviews\health\README.md",
    "reference\areas-of-focus.md",
    "reference\horizons\README.md",
    "todos\sources.yml"
)

foreach ($path in $requiredPaths) {
    if (-not (Test-Path (Join-Path $RepositoryRoot $path))) {
        Add-Failure "required-path" $path "Required GTD path is missing."
    }
}

$registeredItems = @()
foreach ($path in Get-RegisteredPaths) {
    $registeredItems += Get-StableItems $path
}

foreach ($group in $registeredItems | Group-Object Id | Where-Object Count -gt 1) {
    $locations = ($group.Group | ForEach-Object { "$($_.Path):$($_.Line)" }) -join ", "
    Add-Failure "duplicate-stable-id" $locations `
        "Stable ID '$($group.Name)' has multiple registered owners."
}

$nextActionsPath = Join-Path $RepositoryRoot "next-actions.md"
$nextActionText = Get-Content -Raw $nextActionsPath
$projectsPath = Join-Path $RepositoryRoot "projects\index.md"
$projectLines = Get-Content $projectsPath
$currentProject = $null
$lineNumber = 0

foreach ($line in $projectLines) {
    $lineNumber++
    if ($line -match '^- \[ \] `(?<id>[^`]+)`') {
        $currentProject = [pscustomobject]@{
            Id = $Matches.id
            Line = $lineNumber
        }

        if ($nextActionText -notmatch "(?m)^\s+- Project:\s+``$([regex]::Escape($currentProject.Id))``") {
            Add-Failure "project-without-next-action" "projects/index.md:$($currentProject.Line)" `
                "Active project '$($currentProject.Id)' has no canonical Next Action."
        }

        continue
    }

    if (
        $null -ne $currentProject -and
        $line -match '^\s+- Support:\s+\[[^\]]+\]\((?<path>[^)]+)\)'
    ) {
        $supportPath = Join-Path (Join-Path $RepositoryRoot "projects") $Matches.path
        if (-not (Test-Path $supportPath)) {
            Add-Failure "missing-project-support" "projects/index.md:$($currentProject.Line)" `
                "Project '$($currentProject.Id)' references missing support '$($Matches.path)'."
        }

        $currentProject = $null
    }
}

foreach ($file in Get-ChildItem (Join-Path $RepositoryRoot "projects") -Recurse -Filter *.md -File) {
    if ($file.Name -eq "index.md") {
        continue
    }

    $lineNumber = 0
    foreach ($line in Get-Content $file.FullName) {
        $lineNumber++
        if ($line -match '^\s*-\s+\[ \]\s+`(?<id>[^`]+)`') {
            $owner = @($registeredItems | Where-Object Id -eq $Matches.id)
            if ($owner.Count -gt 0) {
                Add-Failure "duplicate-project-action" `
                    "$(Get-RelativePath $file.FullName):$lineNumber" `
                    "Project support duplicates stable ID '$($Matches.id)' owned by $($owner.Path -join ', ')."
            }
        }
    }
}

foreach ($file in Get-ChildItem $RepositoryRoot -Recurse -Filter *.md -File) {
    $lineNumber = 0
    foreach ($line in Get-Content $file.FullName) {
        $lineNumber++
        if (
            $line -match 'https://(?:teams\.microsoft\.com/(?:l/meetup-join|meet)/|' +
                'meet\.google\.com/|[^/\s]+\.zoom\.us/(?:j/\d+|my/[^?\s]+)|' +
                '[^/\s]+\.webex\.com/(?:meet/[^?\s]+|[^/\s]+/j\.php))' -or
            $line -match '^(?:BEGIN:VCALENDAR|BEGIN:VEVENT|ATTENDEE[;:])'
        ) {
            Add-Failure "privacy-calendar-data" `
                "$(Get-RelativePath $file.FullName):$lineNumber" `
                "Raw meeting or calendar data must remain in the external source."
        }
    }
}

$lineNumber = 0
foreach ($line in Get-Content $nextActionsPath) {
    $lineNumber++
    if (
        $line -match '\b20\d{2}-\d{2}-\d{2}\b' -and
        $line -match '\b(?:(?:1[0-2]|[1-9]):[0-5]\d\s*(?:AM|PM)|(?:[01]?\d|2[0-3]):[0-5]\d)\b'
    ) {
        Add-Failure "calendar-in-next-actions" "next-actions.md:$lineNumber" `
            "Exact appointments belong on the external calendar."
    }
}

if ($failures.Count -gt 0) {
    Write-Host "GTD integrity validation failed with $($failures.Count) issue(s):" `
        -ForegroundColor Red
    $failures | ForEach-Object { Write-Host " - $_" -ForegroundColor Red }
    exit 1
}

Write-Host "GTD integrity validation passed." -ForegroundColor Green
