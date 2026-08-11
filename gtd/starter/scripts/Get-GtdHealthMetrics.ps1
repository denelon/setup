#requires -Version 7.0

[CmdletBinding()]
param(
    [string]$RepositoryRoot = (Split-Path $PSScriptRoot -Parent),
    [datetime]$AsOfDate = (Get-Date).Date,
    [switch]$AsJson
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Get-OpenCheckboxCount {
    param([Parameter(Mandatory)][string]$Path)

    if (-not (Test-Path $Path)) {
        return 0
    }

    @(Select-String -Path $Path -Pattern '^\s*-\s+\[\s\]').Count
}

function Get-LatestWeeklyReview {
    $reviewsPath = Join-Path $RepositoryRoot "reviews"
    if (-not (Test-Path $reviewsPath)) {
        return $null
    }

    $review = Get-ChildItem $reviewsPath -File |
        Where-Object { $_.BaseName -match '^\d{4}-W\d{2}$' } |
        Sort-Object BaseName -Descending |
        Select-Object -First 1

    if ($null -eq $review) {
        return $null
    }

    $dateMatch = Select-String `
        -Path $review.FullName `
        -Pattern '^Review started:\s*(?<date>\d{4}-\d{2}-\d{2})' |
        Select-Object -First 1

    $reviewDate = if ($null -ne $dateMatch) {
        [datetime]::ParseExact(
            $dateMatch.Matches[0].Groups["date"].Value,
            "yyyy-MM-dd",
            $null
        )
    } else {
        $null
    }

    [pscustomobject]@{
        File = $review.Name
        ReviewDate = if ($null -ne $reviewDate) {
            $reviewDate.ToString("yyyy-MM-dd")
        } else {
            $null
        }
        AgeDays = if ($null -ne $reviewDate) {
            ($AsOfDate.Date - $reviewDate.Date).Days
        } else {
            $null
        }
    }
}

function Get-WaitingItems {
    $Path = Join-Path $RepositoryRoot "waiting-for.md"
    $items = @()
    if (-not (Test-Path $Path)) {
        return $items
    }

    $currentId = $null
    foreach ($line in Get-Content $Path) {
        if ($line -match '^- \[ \] `(?<id>[^`]+)`') {
            $currentId = $Matches.id
            continue
        }

        if (
            $null -eq $currentId -or
            $line -notmatch '^\s+- Requested:\s*(?<date>\d{4}-\d{2}-\d{2})'
        ) {
            continue
        }

        $date = [datetime]::ParseExact($Matches.date, "yyyy-MM-dd", $null)
        $items += [pscustomobject]@{
            Id = $currentId
            Date = $date.ToString("yyyy-MM-dd")
            AgeDays = ($AsOfDate.Date - $date.Date).Days
        }
        $currentId = $null
    }

    $items
}

$waiting = @(Get-WaitingItems)

$ticklerPath = Join-Path $RepositoryRoot "tickler"
$ticklerFiles = if (Test-Path $ticklerPath) {
    @(
        Get-ChildItem $ticklerPath -File |
            Where-Object { $_.BaseName -match '^\d{4}-\d{2}-\d{2}$' }
    )
} else {
    @()
}
$dueTicklers = @(
    $ticklerFiles | Where-Object {
        [datetime]::ParseExact($_.BaseName, "yyyy-MM-dd", $null).Date -le $AsOfDate.Date
    }
)

$metrics = [ordered]@{
    AsOfDate = $AsOfDate.ToString("yyyy-MM-dd")
    InboxOpen = Get-OpenCheckboxCount (Join-Path $RepositoryRoot "inbox.md")
    NextActionsOpen = Get-OpenCheckboxCount (Join-Path $RepositoryRoot "next-actions.md")
    WaitingForOpen = Get-OpenCheckboxCount (Join-Path $RepositoryRoot "waiting-for.md")
    WaitingOver30Days = @($waiting | Where-Object AgeDays -gt 30).Count
    WaitingOver60Days = @($waiting | Where-Object AgeDays -gt 60).Count
    ProjectsOpen = Get-OpenCheckboxCount (Join-Path $RepositoryRoot "projects\index.md")
    SomedayMaybeOpen = Get-OpenCheckboxCount (Join-Path $RepositoryRoot "someday-maybe.md")
    DueTicklerFiles = $dueTicklers.Count
    DueTicklerItems = @(
        $dueTicklers | ForEach-Object {
            Select-String -Path $_.FullName -Pattern '^\s*-\s+\[\s\]'
        }
    ).Count
    LatestWeeklyReview = Get-LatestWeeklyReview
    Contexts = @(
        Select-String `
            -Path (Join-Path $RepositoryRoot "next-actions.md") `
            -Pattern '^## @' |
            ForEach-Object { $_.Line.Substring(3) }
    )
}

if ($AsJson) {
    $metrics | ConvertTo-Json -Depth 5
} else {
    [pscustomobject]$metrics
}
