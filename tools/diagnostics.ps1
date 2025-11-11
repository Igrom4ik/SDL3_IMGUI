[CmdletBinding()]
param(
    [Parameter()] [string]$RepoRoot = (Split-Path -Parent $PSScriptRoot),
    [Parameter()] [string]$JsonPath = (Join-Path $RepoRoot 'CMakePresets.json'),
    [Parameter()] [string]$File = $null,

    [switch]$Head,
    [int]$HeadLines = 30,
    [switch]$Tail,
    [int]$TailLines = 30,

    [switch]$JsonValidate,
    [switch]$JsonPretty,

    [switch]$ListPresets,
    [switch]$CMakeVersion,
    [switch]$WhereCMake,
    [switch]$PSVersion,

    [switch]$Help
)

function Write-Info($msg) { Write-Host "[INFO] $msg" -ForegroundColor Cyan }
function Write-Warn($msg) { Write-Host "[WARN] $msg" -ForegroundColor Yellow }
function Write-Err ($msg) { Write-Host "[ERROR] $msg" -ForegroundColor Red }

function Show-Help {
    @'
Usage:
  powershell -NoProfile -ExecutionPolicy Bypass -File tools/diagnostics.ps1 [options]

Options:
  -Head [-HeadLines N] [-File <path>]      Show first N lines of file (default N=30)
  -Tail [-TailLines N] [-File <path>]      Show last N lines of file (default N=30)
  -JsonValidate [-JsonPath <path>]         Validate JSON file (default CMakePresets.json)
  -JsonPretty   [-JsonPath <path>]         Pretty print JSON (default CMakePresets.json)
  -ListPresets  [-RepoRoot <path>]         Run "cmake --list-presets=all" in repo root
  -CMakeVersion                           Show cmake --version
  -WhereCMake                             Show cmake path (Get-Command and where.exe)
  -PSVersion                              Show current PowerShell version
  -Help                                   Show this help

Notes:
  - PowerShell 5.1 doesn't support '&&' chaining; use ';' between commands.
  - Use -ExecutionPolicy Bypass to run this script when execution policy is restricted.
'@ | Write-Host
}

$actionSwitches = @('Head','Tail','JsonValidate','JsonPretty','ListPresets','CMakeVersion','WhereCMake','PSVersion','Help')
$anyAction = $actionSwitches | Where-Object { $PSBoundParameters.ContainsKey($_) }

if (-not $anyAction) {
    Show-Help
    return
}

if ($Help) {
    Show-Help
    return
}

if (-not $File) { $File = $JsonPath }

function Ensure-Path([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) {
        Write-Err "Path not found: $Path"
        throw "Path not found: $Path"
    }
}

if ($Head) {
    try {
        Ensure-Path $File
        Write-Info "Head ($HeadLines) of: $File"
        Get-Content -LiteralPath $File -TotalCount $HeadLines | ForEach-Object { $_ }
    } catch {
        Write-Err $_
        exit 1
    }
}

if ($Tail) {
    try {
        Ensure-Path $File
        Write-Info "Tail ($TailLines) of: $File"
        Get-Content -LiteralPath $File -Tail $TailLines | ForEach-Object { $_ }
    } catch {
        Write-Err $_
        exit 1
    }
}

if ($JsonValidate) {
    try {
        Ensure-Path $JsonPath
        $null = Get-Content -LiteralPath $JsonPath -Raw | ConvertFrom-Json
        Write-Host 'JSON is valid' -ForegroundColor Green
    } catch {
        Write-Err ("JSON is invalid: " + $_.Exception.Message)
        exit 2
    }
}

if ($JsonPretty) {
    try {
        Ensure-Path $JsonPath
        $obj = Get-Content -LiteralPath $JsonPath -Raw | ConvertFrom-Json
        $obj | ConvertTo-Json -Depth 20
    } catch {
        Write-Err ("Cannot pretty-print JSON: " + $_.Exception.Message)
        exit 3
    }
}

if ($ListPresets) {
    try {
        Ensure-Path $RepoRoot
        Push-Location $RepoRoot
        Write-Info "cmake --list-presets=all"
        cmake --list-presets=all
    } catch {
        Write-Err $_
        exit 4
    } finally {
        if ($null -ne (Get-Location -ErrorAction SilentlyContinue)) { Pop-Location }
    }
}

if ($CMakeVersion) {
    try {
        Write-Info "cmake --version"
        cmake --version
    } catch {
        Write-Err $_
        exit 5
    }
}

if ($WhereCMake) {
    try {
        $cmd = Get-Command cmake -ErrorAction Stop
        Write-Info ("Get-Command cmake: " + $cmd.Source)
    } catch {
        Write-Warn "Get-Command cmake failed: $($_.Exception.Message)"
    }
    try {
        Write-Info 'where.exe cmake'
        where.exe cmake
    } catch {
        Write-Warn "where.exe not available"
    }
}

if ($PSVersion) {
    try {
        Write-Info "PowerShell version"
        $v = $PSVersionTable.PSVersion
        if ($v) { Write-Host $v } else { Write-Warn 'Cannot read $PSVersionTable.PSVersion' }
    } catch {
        Write-Err $_
    }
}
