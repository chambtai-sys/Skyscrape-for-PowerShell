<#
.SYNOPSIS
    Skyscrape for PowerShell - Launcher Script
.DESCRIPTION
    Launcher and CLI frontend for Skyscrape, an interactive keyboard layout maker.
    If run without arguments, launches the visual terminal keyboard layout editor.
.PARAMETER Interactive
    Force launches the visual interactive terminal editor.
.PARAMETER Preset
    Creates a layout based on standard presets: QWERTY, Colemak, Dvorak, or Workman.
.PARAMETER ExportFormat
    Export format for the layout: KLC (Microsoft Keyboard Layout Creator), REG (Registry Scancode Map), or PS1 (portable translator).
.PARAMETER OutPath
    Target destination path to save the exported file.
.PARAMETER ApplyRegistry
    If generating a REG scancode map, applies the binary mapping directly to the Windows registry (requires Administrator rights).
.EXAMPLE
    # Launch interactive visual keyboard editor
    .\Skyscrape.ps1

.EXAMPLE
    # Directly export Colemak registry remappings
    .\Skyscrape.ps1 -Preset Colemak -ExportFormat REG -OutPath .\colemak_remap.reg
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [switch]$Interactive,

    [Parameter(Mandatory = $false, Position = 0)]
    [ValidateSet("QWERTY", "Colemak", "Dvorak", "Workman")]
    [string]$Preset,

    [Parameter(Mandatory = $false, Position = 1)]
    [ValidateSet("KLC", "REG", "PS1")]
    [string]$ExportFormat,

    [Parameter(Mandatory = $false, Position = 2)]
    [string]$OutPath,

    [Parameter(Mandatory = $false)]
    [switch]$ApplyRegistry
)

$ErrorActionPreference = "Stop"

# Import the local module
$ModulePath = Join-Path $PSScriptRoot "Skyscrape.psd1"
if (Test-Path $ModulePath) {
    Import-Module $ModulePath -Force
} else {
    Import-Module (Join-Path $PSScriptRoot "Skyscrape.psm1") -Force
}

# Determine execution mode
$DirectExport = (![string]::IsNullOrEmpty($Preset) -and ![string]::IsNullOrEmpty($ExportFormat) -and ![string]::IsNullOrEmpty($OutPath))

if ($DirectExport) {
    Write-Host "Skyscrape: Commencing Direct CLI Export Mode..." -ForegroundColor Cyan
    Write-Host "Loading Preset: $Preset" -ForegroundColor Gray
    $layout = Get-SkyscrapeLayout -Preset $Preset

    Write-Host "Exporting to ($ExportFormat) -> $OutPath" -ForegroundColor Gray
    Export-SkyscrapeLayout -Layout $layout -Path $OutPath -Format $ExportFormat -Apply:$ApplyRegistry
    Write-Host "Export complete! Layout file generated successfully." -ForegroundColor Green
}
else {
    # Default to interactive visual terminal mode
    Write-Host "Skyscrape: Starting Interactive Visual Layout Editor..." -ForegroundColor Cyan
    $layout = $null
    if (![string]::IsNullOrEmpty($Preset)) {
        $layout = Get-SkyscrapeLayout -Preset $Preset
    }
    Edit-SkyscrapeLayout -Layout $layout
}
