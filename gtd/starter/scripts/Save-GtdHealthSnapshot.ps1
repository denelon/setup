#requires -Version 7.0

[CmdletBinding()]
param(
    [string]$RepositoryRoot = (Split-Path $PSScriptRoot -Parent),
    [datetime]$AssessmentDate = (Get-Date).Date,
    [Parameter(Mandatory)][ValidateRange(0, 5)][int]$WeeklyTrust,
    [Parameter(Mandatory)][ValidateRange(0, 5)][int]$WeeklyMentalRelief,
    [ValidateRange(0, 100)][Nullable[int]]$OverallScore,
    [string]$Rating,
    [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$metrics = & (Join-Path $PSScriptRoot "Get-GtdHealthMetrics.ps1") `
    -RepositoryRoot $RepositoryRoot `
    -AsOfDate $AssessmentDate `
    -AsJson |
    ConvertFrom-Json

$snapshot = [ordered]@{
    AssessmentDate = $AssessmentDate.ToString("yyyy-MM-dd")
    Metrics = $metrics
    Pulse = [ordered]@{
        WeeklyTrust = $WeeklyTrust
        WeeklyMentalRelief = $WeeklyMentalRelief
    }
    OverallScore = $OverallScore
    Rating = if ([string]::IsNullOrWhiteSpace($Rating)) { $null } else { $Rating }
}

$healthDirectory = Join-Path $RepositoryRoot "reviews\health"
$ledgerPath = Join-Path $healthDirectory "trends.jsonl"
New-Item -ItemType Directory -Path $healthDirectory -Force | Out-Null

$existing = @()
if (Test-Path $ledgerPath) {
    $existing = @(
        Get-Content $ledgerPath |
            Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
    )
}

$duplicate = @(
    $existing |
        ForEach-Object { $_ | ConvertFrom-Json } |
        Where-Object AssessmentDate -eq $snapshot.AssessmentDate
)

if ($duplicate.Count -gt 0 -and -not $Force) {
    throw "A snapshot already exists for $($snapshot.AssessmentDate). Use -Force to replace it."
}

if ($duplicate.Count -gt 0) {
    $existing = @(
        $existing |
            Where-Object {
                ($_ | ConvertFrom-Json).AssessmentDate -ne $snapshot.AssessmentDate
            }
    )
}

@($existing) + ($snapshot | ConvertTo-Json -Depth 7 -Compress) |
    Set-Content -Path $ledgerPath -Encoding utf8

[pscustomobject]$snapshot
