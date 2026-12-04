<#
.SYNOPSIS
  Shows which translated documents changed since the last sync.

.DESCRIPTION
  Compares the SHA-256 hash ("fingerprint") of every Markdown file in docs/en, docs/fr
  and docs/nl with the hash stored in docs/.sync-state.json at the last sync.
  Line endings are normalised before hashing (Windows CRLF is treated as LF), so a file
  that Git only rewrote with different line endings is NOT reported as changed.
  Statuses: unchanged, changed, new (not in the sync state yet), missing (file does not exist).

  With -Update, the current hashes are written to docs/.sync-state.json
  (run this after the translations have been synced).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File tools/sync-status.ps1
  powershell -ExecutionPolicy Bypass -File tools/sync-status.ps1 -Update
#>
param([switch]$Update)

$ErrorActionPreference = 'Stop'
$root      = Split-Path -Parent $PSScriptRoot
$docs      = Join-Path $root 'docs'
$stateFile = Join-Path $docs '.sync-state.json'
$languages = @('en', 'fr', 'nl')

# Collect all document names that exist in at least one language
$names = @()
foreach ($lang in $languages) {
    $dir = Join-Path $docs $lang
    if (Test-Path $dir) {
        $names += Get-ChildItem -Path $dir -Filter '*.md' -File | ForEach-Object { $_.Name }
    }
}
$names = $names | Sort-Object -Unique

# Read the previous state (if any)
$state = @{}
if (Test-Path $stateFile) {
    $json = Get-Content -Path $stateFile -Raw -Encoding UTF8 | ConvertFrom-Json
    foreach ($fileProp in $json.PSObject.Properties) {
        $state[$fileProp.Name] = @{}
        foreach ($langProp in $fileProp.Value.PSObject.Properties) {
            $state[$fileProp.Name][$langProp.Name] = $langProp.Value
        }
    }
}

# Hash of the file's text with line endings normalised to LF (CRLF and lone CR become LF),
# so that only real content changes count, not line-ending conversions by Git.
$sha256 = [System.Security.Cryptography.SHA256]::Create()
function Get-NormalizedHash([string]$Path) {
    $text  = [System.IO.File]::ReadAllText($Path, [System.Text.Encoding]::UTF8)
    $text  = $text -replace "`r`n", "`n" -replace "`r", "`n"
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($text)
    return ([System.BitConverter]::ToString($sha256.ComputeHash($bytes)) -replace '-', '')
}

$newState = [ordered]@{}
$anyChange = $false

foreach ($name in $names) {
    $newState[$name] = [ordered]@{}
    $statuses = @()
    foreach ($lang in $languages) {
        $path = Join-Path (Join-Path $docs $lang) $name
        if (-not (Test-Path $path)) {
            $statuses += "${lang}: missing"
            $anyChange = $true
            continue
        }
        $hash = Get-NormalizedHash $path
        $newState[$name][$lang] = $hash
        if (-not $state.ContainsKey($name) -or -not $state[$name].ContainsKey($lang)) {
            $statuses += "${lang}: new"
            $anyChange = $true
        } elseif ($state[$name][$lang] -ne $hash) {
            $statuses += "${lang}: changed"
            $anyChange = $true
        } else {
            $statuses += "${lang}: unchanged"
        }
    }
    Write-Output ("{0,-40} {1}" -f $name, ($statuses -join ' | '))
}

if (-not $anyChange) {
    Write-Output ''
    Write-Output 'All documents are in sync.'
}

if ($Update) {
    $out = $newState | ConvertTo-Json -Depth 5
    [System.IO.File]::WriteAllText($stateFile, $out, (New-Object System.Text.UTF8Encoding($false)))
    Write-Output ''
    Write-Output "Sync state updated: $stateFile"
}
