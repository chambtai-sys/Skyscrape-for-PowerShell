# Skyscrape for PowerShell - Unit Tests
# (c) 2026 Perseu. Licensed under the MIT License.

$ErrorActionPreference = "Stop"
Import-Module ./Skyscrape.psd1 -Force

$testsPassed = 0
$testsFailed = 0

function Assert-Equal {
    param(
        [object]$Actual,
        [object]$Expected,
        [string]$Message
    )
    if ($Actual -eq $Expected) {
        Write-Host "  [PASS] $Message" -ForegroundColor Green
        $global:testsPassed++
    } else {
        Write-Host "  [FAIL] $Message" -ForegroundColor Red
        Write-Host "         Expected: '$Expected'" -ForegroundColor DarkRed
        Write-Host "         Actual:   '$Actual'" -ForegroundColor DarkRed
        $global:testsFailed++
    }
}

function Assert-NotNull {
    param(
        [object]$Value,
        [string]$Message
    )
    if ($null -ne $Value) {
        Write-Host "  [PASS] $Message" -ForegroundColor Green
        $global:testsPassed++
    } else {
        Write-Host "  [FAIL] $Message" -ForegroundColor Red
        $global:testsFailed++
    }
}

function Assert-Like {
    param(
        [string]$Actual,
        [string]$Pattern,
        [string]$Message
    )
    if ($Actual -like $Pattern) {
        Write-Host "  [PASS] $Message" -ForegroundColor Green
        $global:testsPassed++
    } else {
        Write-Host "  [FAIL] $Message" -ForegroundColor Red
        Write-Host "         Expected pattern: '$Pattern'" -ForegroundColor DarkRed
        Write-Host "         Actual value:     '$Actual'" -ForegroundColor DarkRed
        $global:testsFailed++
    }
}

Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "Running Skyscrape Unit Tests..." -ForegroundColor Yellow
Write-Host "==============================================" -ForegroundColor Cyan

# Test 1: Get-SkyscrapeLayout QWERTY Preset
Write-Host "Test Set 1: Preset Loaders" -ForegroundColor Cyan
$qwerty = Get-SkyscrapeLayout -Preset "QWERTY"
Assert-NotNull $qwerty "QWERTY layout object loaded"
Assert-Equal $qwerty.Name "QWERTY" "Preset name is QWERTY"
Assert-Equal $qwerty.Keys.Count 48 "QWERTY has 48 physical keys mapped"

# Test 2: Get-SkyscrapeLayout Colemak Preset
$colemak = Get-SkyscrapeLayout -Preset "Colemak"
Assert-Equal $colemak.Name "Colemak" "Preset name is Colemak"
# Confirm 'e' physical key is mapped to 'f' in Colemak
$key12 = $colemak.Keys | Where-Object { $_.Scancode -eq "12" }
Assert-Equal $key12.Base "f" "Colemak maps scancode 12 to character 'f'"
Assert-Equal $key12.Shift "F" "Colemak maps scancode 12 to shift character 'F'"

# Test 3: New-SkyscrapeLayout Custom Layout creation
Write-Host "Test Set 2: New Custom Layouts" -ForegroundColor Cyan
$custom = New-SkyscrapeLayout -Name "SuperLayout" -Description "My epic keyboard" -BaseOnPreset "Workman"
Assert-Equal $custom.Name "SuperLayout" "Custom layout name is set"
Assert-Equal $custom.Description "My epic keyboard" "Custom layout description is set"
# Verify Workman characteristics
$key11 = $custom.Keys | Where-Object { $_.Scancode -eq "11" }
Assert-Equal $key11.Base "d" "Custom Workman-based layout maps scancode 11 to 'd'"

# Test 4: Registry Scancode Map compilation
Write-Host "Test Set 3: Registry Scancode Binary Compiler" -ForegroundColor Cyan
$remaps = [ordered]@{
    "3a" = "1d"  # Caps Lock -> Left Control
    "01" = "3a"  # Escape -> Caps Lock
}
$bytes = Get-RegistryScancodeBytes -Remaps $remaps
# Binary structure: 8 bytes header + 4 bytes count (3) + 4 bytes mapping 1 + 4 bytes mapping 2 + 4 bytes terminator = 24 bytes
Assert-Equal $bytes.Length 24 "Registry Scancode Map byte length is exactly 24 bytes"
# Header checks
Assert-Equal $bytes[0] 0 "Byte 0 (Header) is 0"
Assert-Equal $bytes[7] 0 "Byte 7 (Header) is 0"
# Entry Count check: count is 3 (little-endian: 03, 00, 00, 00)
Assert-Equal $bytes[8] 3 "Byte 8 (Count) is 3"
Assert-Equal $bytes[9] 0 "Byte 9 (Count) is 0"
# Remap 1: CapsLock (3a) -> Left Control (1d). Target scancode (1d 00) + Source scancode (3a 00)
Assert-Equal $bytes[12] 29 "Byte 12 (Target Low, 0x1d=29) is 29"
Assert-Equal $bytes[13] 0  "Byte 13 (Target High) is 0"
Assert-Equal $bytes[14] 58 "Byte 14 (Source Low, 0x3a=58) is 58"
Assert-Equal $bytes[15] 0  "Byte 15 (Source High) is 0"
# Terminator checks
Assert-Equal $bytes[20] 0 "Byte 20 (Terminator) is 0"
Assert-Equal $bytes[23] 0 "Byte 23 (Terminator) is 0"

# Test 5: MSKLC (.klc) Generation
Write-Host "Test Set 4: MSKLC Format Writer" -ForegroundColor Cyan
$klc = Get-KlcFileContent -Layout $colemak
Assert-Like $klc "*KBD`tColemak*" "KLC output contains KBD Colemak header"
Assert-Like $klc "*SHIFTSTATE*" "KLC output contains SHIFTSTATE section"
Assert-Like $klc "*LAYOUT*" "KLC output contains LAYOUT section"
Assert-Like $klc "*KEYNAME*" "KLC output contains KEYNAME section"
Assert-Like $klc "*KEYNAME_EXT*" "KLC output contains KEYNAME_EXT section"
Assert-Like $klc "*LANGUAGENAMES*" "KLC output contains LANGUAGENAMES section"
Assert-Like $klc "*DESCRIPTIONS*" "KLC output contains DESCRIPTIONS section"
Assert-Like $klc "*ENDKBD*" "KLC output contains ENDKBD footer"

# Test 6: Interactive Editor Mock run
Write-Host "Test Set 5: Interactive Visual CLI Mock Execution" -ForegroundColor Cyan
$mockedLayout = Edit-SkyscrapeLayout -Layout $qwerty -MockInputs @("Q")
Assert-Equal $mockedLayout.Name "QWERTY" "Mock interactive mode completed successfully on 'Q' (Quit)"

Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "Test Run Completed." -ForegroundColor Yellow
Write-Host "Passed: $testsPassed" -ForegroundColor Green
Write-Host "Failed: $testsFailed" -ForegroundColor Red
Write-Host "==============================================" -ForegroundColor Cyan

if ($testsFailed -gt 0) {
    exit 1
} else {
    exit 0
}
