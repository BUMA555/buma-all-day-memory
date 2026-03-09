param(
  [string]$InputFile,
  [string]$ArchiveRoot = "D:\\OpenClaw\\buma-all-day-memory\\chat-archive",
  [string]$SessionName = "manual-session",
  [string]$RiskReason = "manual-backup"
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

if (-not $InputFile) { throw 'InputFile is required.' }
if (-not (Test-Path $InputFile)) { throw "Input file not found: $InputFile" }

$timestamp = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$day = Get-Date -Format 'yyyy-MM-dd'

$rawDir = Join-Path $ArchiveRoot 'raw'
$coreDir = Join-Path $ArchiveRoot 'core'
$dailyDir = Join-Path $ArchiveRoot 'daily'
$handoffDir = Join-Path $ArchiveRoot 'handoff'

foreach ($dir in @($rawDir, $coreDir, $dailyDir, $handoffDir)) {
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
}

$content = Get-Content -Raw -Encoding UTF8 $InputFile
$lines = Get-Content -Encoding UTF8 $InputFile

$rawPath = Join-Path $rawDir ("$day-$SessionName-$timestamp.md")
Set-Content -Path $rawPath -Value $content -Encoding UTF8

$bulletCandidates = @()
foreach ($line in $lines) {
  $trimmed = $line.Trim()
  if (-not $trimmed) { continue }
  if ($trimmed.Length -gt 160) { $trimmed = $trimmed.Substring(0, 160) + '...' }
  $bulletCandidates += $trimmed
}

$top = $bulletCandidates | Select-Object -First 12

$summary = @(
  "# Session Core Summary",
  "",
  "- Date: $day",
  "- Session: $SessionName",
  "- Risk trigger: $RiskReason",
  "- Source: $InputFile",
  "- Total lines: $($lines.Count)",
  "",
  "## Core Points",
  ""
)
$summary += ($top | ForEach-Object { "- $_" })
$summaryText = ($summary -join "`r`n")

$corePath = Join-Path $coreDir ("$day-$SessionName-core.md")
Set-Content -Path $corePath -Value $summaryText -Encoding UTF8

$handoff = @(
  "# Session Handoff",
  "",
  "- Latest session: $SessionName",
  "- Date: $day",
  "- Risk trigger: $RiskReason",
  "- Core summary: $(Split-Path $corePath -Leaf)",
  "",
  "## Continue From Here",
  "- Read the core summary first.",
  "- Fall back to raw archive only if details are missing.",
  "",
  "## Snapshot",
  ""
)
$handoff += ($top | Select-Object -First 6 | ForEach-Object { "- $_" })
$handoffText = ($handoff -join "`r`n")

$handoffPath = Join-Path $handoffDir 'latest-handoff.md'
Set-Content -Path $handoffPath -Value $handoffText -Encoding UTF8

$dailyPath = Join-Path $dailyDir ("$day.md")
$dailyBlock = @(
  "## $timestamp / $SessionName",
  "- Source: $InputFile",
  "- Total lines: $($lines.Count)"
)
$dailyBlock += ($top | Select-Object -First 8 | ForEach-Object { "- $_" })
Add-Content -Path $dailyPath -Value (("`r`n" + ($dailyBlock -join "`r`n") + "`r`n")) -Encoding UTF8

Write-Output "RAW=$rawPath"
Write-Output "CORE=$corePath"
Write-Output "HANDOFF=$handoffPath"
Write-Output "DAILY=$dailyPath"
