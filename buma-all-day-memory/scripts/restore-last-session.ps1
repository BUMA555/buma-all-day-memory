param(
  [string]$ArchiveRoot = ".\\chat-archive"
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$handoffPath = Join-Path $ArchiveRoot 'handoff\\latest-handoff.md'
if (-not (Test-Path $handoffPath)) { throw "Handoff file not found: $handoffPath" }
Get-Content -Path $handoffPath -Encoding UTF8
