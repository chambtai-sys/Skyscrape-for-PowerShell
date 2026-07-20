# Skyscrape for PowerShell - Keyboard Layout Generator Module
# (c) 2026 Perseu. Licensed under the MIT License.

# Helper to convert character or unicode hex to 4-character hex format
function ConvertTo-HexUnicode {
    param([object]$Value)
    if ($null -eq $Value -or $Value -eq "" -or $Value -eq -1 -or $Value -eq "-1") {
        return "-1"
    }
    $strVal = $Value.ToString()
    if ($strVal.Length -eq 4 -and $strVal -match '^[0-9a-fA-F]{4}$') {
        return $strVal.ToLower()
    }
    if ($strVal.Length -gt 0) {
        $charCode = [int][char]$strVal[0]
        return "{0:x4}" -f $charCode
    }
    return "-1"
}

# Returns the definition of standard key templates
function Get-DefaultKeys {
    # Returns an array of keys mapping: Scancode, VirtualKey, Cap, Base, Shift, AltGr, ShiftAltGr
    $keys = @(
        # Row 1 (Number Row)
        @{ Scancode = "29"; VirtualKey = "OEM_3";       Cap = 0; Base = '`'; Shift = "~"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "02"; VirtualKey = "1";           Cap = 0; Base = "1"; Shift = "!"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "03"; VirtualKey = "2";           Cap = 0; Base = "2"; Shift = "@"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "04"; VirtualKey = "3";           Cap = 0; Base = "3"; Shift = "#"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "05"; VirtualKey = "4";           Cap = 0; Base = "4"; Shift = "$"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "06"; VirtualKey = "5";           Cap = 0; Base = "5"; Shift = "%"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "07"; VirtualKey = "6";           Cap = 0; Base = "6"; Shift = "^"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "08"; VirtualKey = "7";           Cap = 0; Base = "7"; Shift = "&"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "09"; VirtualKey = "8";           Cap = 0; Base = "8"; Shift = "*"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "0a"; VirtualKey = "9";           Cap = 0; Base = "9"; Shift = "("; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "0b"; VirtualKey = "0";           Cap = 0; Base = "0"; Shift = ")"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "0c"; VirtualKey = "OEM_MINUS";   Cap = 0; Base = "-"; Shift = "_"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "0d"; VirtualKey = "OEM_PLUS";    Cap = 0; Base = "="; Shift = "+"; AltGr = "-1"; ShiftAltGr = "-1" }

        # Row 2 (QWERTY UIOP)
        @{ Scancode = "10"; VirtualKey = "Q";           Cap = 1; Base = "q"; Shift = "Q"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "11"; VirtualKey = "W";           Cap = 1; Base = "w"; Shift = "W"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "12"; VirtualKey = "E";           Cap = 1; Base = "e"; Shift = "E"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "13"; VirtualKey = "R";           Cap = 1; Base = "r"; Shift = "R"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "14"; VirtualKey = "T";           Cap = 1; Base = "t"; Shift = "T"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "15"; VirtualKey = "Y";           Cap = 1; Base = "y"; Shift = "Y"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "16"; VirtualKey = "U";           Cap = 1; Base = "u"; Shift = "U"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "17"; VirtualKey = "I";           Cap = 1; Base = "i"; Shift = "I"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "18"; VirtualKey = "O";           Cap = 1; Base = "o"; Shift = "O"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "19"; VirtualKey = "P";           Cap = 1; Base = "p"; Shift = "P"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "1a"; VirtualKey = "OEM_4";       Cap = 0; Base = "["; Shift = "{"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "1b"; VirtualKey = "OEM_6";       Cap = 0; Base = "]"; Shift = "}"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "2b"; VirtualKey = "OEM_5";       Cap = 0; Base = '\'; Shift = "|"; AltGr = "-1"; ShiftAltGr = "-1" }

        # Row 3 (Home Row)
        @{ Scancode = "1e"; VirtualKey = "A";           Cap = 1; Base = "a"; Shift = "A"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "1f"; VirtualKey = "S";           Cap = 1; Base = "s"; Shift = "S"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "20"; VirtualKey = "D";           Cap = 1; Base = "d"; Shift = "D"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "21"; VirtualKey = "F";           Cap = 1; Base = "f"; Shift = "F"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "22"; VirtualKey = "G";           Cap = 1; Base = "g"; Shift = "G"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "23"; VirtualKey = "H";           Cap = 1; Base = "h"; Shift = "H"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "24"; VirtualKey = "J";           Cap = 1; Base = "j"; Shift = "J"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "25"; VirtualKey = "K";           Cap = 1; Base = "k"; Shift = "K"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "26"; VirtualKey = "L";           Cap = 1; Base = "l"; Shift = "L"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "27"; VirtualKey = "OEM_1";       Cap = 0; Base = ";"; Shift = ":"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "28"; VirtualKey = "OEM_7";       Cap = 0; Base = "'"; Shift = '"'; AltGr = "-1"; ShiftAltGr = "-1" }

        # Row 4 (Bottom Row)
        @{ Scancode = "2c"; VirtualKey = "Z";           Cap = 1; Base = "z"; Shift = "Z"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "2d"; VirtualKey = "X";           Cap = 1; Base = "x"; Shift = "X"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "2e"; VirtualKey = "C";           Cap = 1; Base = "c"; Shift = "C"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "2f"; VirtualKey = "V";           Cap = 1; Base = "v"; Shift = "V"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "30"; VirtualKey = "B";           Cap = 1; Base = "b"; Shift = "B"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "31"; VirtualKey = "N";           Cap = 1; Base = "n"; Shift = "N"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "32"; VirtualKey = "M";           Cap = 1; Base = "m"; Shift = "M"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "33"; VirtualKey = "OEM_COMMA";   Cap = 0; Base = ","; Shift = "<"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "34"; VirtualKey = "OEM_PERIOD";  Cap = 0; Base = "."; Shift = ">"; AltGr = "-1"; ShiftAltGr = "-1" }
        @{ Scancode = "35"; VirtualKey = "OEM_2";       Cap = 0; Base = "/"; Shift = "?"; AltGr = "-1"; ShiftAltGr = "-1" }

        # Space Bar
        @{ Scancode = "39"; VirtualKey = "SPACE";       Cap = 0; Base = " "; Shift = " "; AltGr = "-1"; ShiftAltGr = "-1" }
    )

    $result = [System.Collections.Generic.List[PSCustomObject]]::new()
    foreach ($k in $keys) {
        $result.Add([PSCustomObject]$k)
    }
    return $result
}

# Get keyboard layout preset definitions
function Get-SkyscrapeLayout {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false, Position = 0)]
        [ValidateSet("QWERTY", "Colemak", "Dvorak", "Workman")]
        [string]$Preset = "QWERTY"
    )

    $layout = [PSCustomObject]@{
        Name           = $Preset
        Description    = "Skyscrape preset for $Preset layout"
        LocaleName     = "en-US"
        LocaleId       = "00000409"
        Keys           = Get-DefaultKeys
        RegistryRemaps = @{}
    }

    if ($Preset -eq "Colemak") {
        $layout.Description = "Colemak Keyboard Layout - Optimized for touch typing"
        # Remap standard alphanumeric keys to Colemak
        $colemakMaps = @{
            "12" = @{ VirtualKey = "F";     Cap = 1; Base = "f"; Shift = "F" }
            "13" = @{ VirtualKey = "P";     Cap = 1; Base = "p"; Shift = "P" }
            "14" = @{ VirtualKey = "G";     Cap = 1; Base = "g"; Shift = "G" }
            "15" = @{ VirtualKey = "J";     Cap = 1; Base = "j"; Shift = "J" }
            "16" = @{ VirtualKey = "L";     Cap = 1; Base = "l"; Shift = "L" }
            "17" = @{ VirtualKey = "U";     Cap = 1; Base = "u"; Shift = "U" }
            "18" = @{ VirtualKey = "Y";     Cap = 1; Base = "y"; Shift = "Y" }
            "19" = @{ VirtualKey = "OEM_1"; Cap = 0; Base = ";"; Shift = ":" }
            "1f" = @{ VirtualKey = "R";     Cap = 1; Base = "r"; Shift = "R" }
            "20" = @{ VirtualKey = "S";     Cap = 1; Base = "s"; Shift = "S" }
            "21" = @{ VirtualKey = "T";     Cap = 1; Base = "t"; Shift = "T" }
            "22" = @{ VirtualKey = "D";     Cap = 1; Base = "d"; Shift = "D" }
            "24" = @{ VirtualKey = "N";     Cap = 1; Base = "n"; Shift = "N" }
            "25" = @{ VirtualKey = "E";     Cap = 1; Base = "e"; Shift = "E" }
            "26" = @{ VirtualKey = "I";     Cap = 1; Base = "i"; Shift = "I" }
            "27" = @{ VirtualKey = "O";     Cap = 1; Base = "o"; Shift = "O" }
            "30" = @{ VirtualKey = "K";     Cap = 1; Base = "k"; Shift = "K" }
        }
        foreach ($sc in $colemakMaps.Keys) {
            $keyToUpdate = $layout.Keys | Where-Object { $_.Scancode -eq $sc }
            if ($keyToUpdate) {
                $keyToUpdate.VirtualKey = $colemakMaps[$sc].VirtualKey
                $keyToUpdate.Cap        = $colemakMaps[$sc].Cap
                $keyToUpdate.Base       = $colemakMaps[$sc].Base
                $keyToUpdate.Shift      = $colemakMaps[$sc].Shift
            }
        }
    }
    elseif ($Preset -eq "Dvorak") {
        $layout.Description = "Dvorak Simplified Keyboard Layout - Minimal finger movement"
        $dvorakMaps = @{
            "0c" = @{ VirtualKey = "OEM_4";       Cap = 0; Base = "["; Shift = "{" }
            "0d" = @{ VirtualKey = "OEM_6";       Cap = 0; Base = "]"; Shift = "}" }
            "10" = @{ VirtualKey = "OEM_7";       Cap = 0; Base = "'"; Shift = '"' }
            "11" = @{ VirtualKey = "OEM_COMMA";   Cap = 0; Base = ","; Shift = "<" }
            "12" = @{ VirtualKey = "OEM_PERIOD";  Cap = 0; Base = "."; Shift = ">" }
            "13" = @{ VirtualKey = "P";           Cap = 1; Base = "p"; Shift = "P" }
            "14" = @{ VirtualKey = "Y";           Cap = 1; Base = "y"; Shift = "Y" }
            "15" = @{ VirtualKey = "F";           Cap = 1; Base = "f"; Shift = "F" }
            "16" = @{ VirtualKey = "G";           Cap = 1; Base = "g"; Shift = "G" }
            "17" = @{ VirtualKey = "C";           Cap = 1; Base = "c"; Shift = "C" }
            "18" = @{ VirtualKey = "R";           Cap = 1; Base = "r"; Shift = "R" }
            "19" = @{ VirtualKey = "L";           Cap = 1; Base = "l"; Shift = "L" }
            "1a" = @{ VirtualKey = "OEM_2";       Cap = 0; Base = "/"; Shift = "?" }
            "1b" = @{ VirtualKey = "OEM_PLUS";    Cap = 0; Base = "="; Shift = "+" }
            "1e" = @{ VirtualKey = "A";           Cap = 1; Base = "a"; Shift = "A" }
            "1f" = @{ VirtualKey = "O";           Cap = 1; Base = "o"; Shift = "O" }
            "20" = @{ VirtualKey = "E";           Cap = 1; Base = "e"; Shift = "E" }
            "21" = @{ VirtualKey = "U";           Cap = 1; Base = "u"; Shift = "U" }
            "22" = @{ VirtualKey = "I";           Cap = 1; Base = "i"; Shift = "I" }
            "23" = @{ VirtualKey = "D";           Cap = 1; Base = "d"; Shift = "D" }
            "24" = @{ VirtualKey = "H";           Cap = 1; Base = "h"; Shift = "H" }
            "25" = @{ VirtualKey = "T";           Cap = 1; Base = "t"; Shift = "T" }
            "26" = @{ VirtualKey = "N";           Cap = 1; Base = "n"; Shift = "N" }
            "27" = @{ VirtualKey = "S";           Cap = 1; Base = "s"; Shift = "S" }
            "28" = @{ VirtualKey = "OEM_MINUS";   Cap = 0; Base = "-"; Shift = "_" }
            "2c" = @{ VirtualKey = "OEM_1";       Cap = 0; Base = ";"; Shift = ":" }
            "2d" = @{ VirtualKey = "Q";           Cap = 1; Base = "q"; Shift = "Q" }
            "2e" = @{ VirtualKey = "J";           Cap = 1; Base = "j"; Shift = "J" }
            "2f" = @{ VirtualKey = "K";           Cap = 1; Base = "k"; Shift = "K" }
            "30" = @{ VirtualKey = "X";           Cap = 1; Base = "x"; Shift = "X" }
            "31" = @{ VirtualKey = "B";           Cap = 1; Base = "b"; Shift = "B" }
            "32" = @{ VirtualKey = "M";           Cap = 1; Base = "m"; Shift = "M" }
            "33" = @{ VirtualKey = "W";           Cap = 1; Base = "w"; Shift = "W" }
            "34" = @{ VirtualKey = "V";           Cap = 1; Base = "v"; Shift = "V" }
            "35" = @{ VirtualKey = "Z";           Cap = 1; Base = "z"; Shift = "Z" }
        }
        foreach ($sc in $dvorakMaps.Keys) {
            $keyToUpdate = $layout.Keys | Where-Object { $_.Scancode -eq $sc }
            if ($keyToUpdate) {
                $keyToUpdate.VirtualKey = $dvorakMaps[$sc].VirtualKey
                $keyToUpdate.Cap        = $dvorakMaps[$sc].Cap
                $keyToUpdate.Base       = $dvorakMaps[$sc].Base
                $keyToUpdate.Shift      = $dvorakMaps[$sc].Shift
            }
        }
    }
    elseif ($Preset -eq "Workman") {
        $layout.Description = "Workman Keyboard Layout - Reduced lateral finger movement"
        $workmanMaps = @{
            "11" = @{ VirtualKey = "D";     Cap = 1; Base = "d"; Shift = "D" }
            "12" = @{ VirtualKey = "R";     Cap = 1; Base = "r"; Shift = "R" }
            "13" = @{ VirtualKey = "W";     Cap = 1; Base = "w"; Shift = "W" }
            "14" = @{ VirtualKey = "B";     Cap = 1; Base = "b"; Shift = "B" }
            "15" = @{ VirtualKey = "J";     Cap = 1; Base = "j"; Shift = "J" }
            "16" = @{ VirtualKey = "F";     Cap = 1; Base = "f"; Shift = "F" }
            "17" = @{ VirtualKey = "U";     Cap = 1; Base = "u"; Shift = "U" }
            "18" = @{ VirtualKey = "P";     Cap = 1; Base = "p"; Shift = "P" }
            "19" = @{ VirtualKey = "OEM_1"; Cap = 0; Base = ";"; Shift = ":" }
            "20" = @{ VirtualKey = "H";     Cap = 1; Base = "h"; Shift = "H" }
            "21" = @{ VirtualKey = "T";     Cap = 1; Base = "t"; Shift = "T" }
            "22" = @{ VirtualKey = "G";     Cap = 1; Base = "g"; Shift = "G" }
            "23" = @{ VirtualKey = "Y";     Cap = 1; Base = "y"; Shift = "Y" }
            "24" = @{ VirtualKey = "N";     Cap = 1; Base = "n"; Shift = "N" }
            "25" = @{ VirtualKey = "E";     Cap = 1; Base = "e"; Shift = "E" }
            "26" = @{ VirtualKey = "O";     Cap = 1; Base = "o"; Shift = "O" }
            "27" = @{ VirtualKey = "I";     Cap = 1; Base = "i"; Shift = "I" }
            "2e" = @{ VirtualKey = "M";     Cap = 1; Base = "m"; Shift = "M" }
            "2f" = @{ VirtualKey = "C";     Cap = 1; Base = "c"; Shift = "C" }
            "30" = @{ VirtualKey = "V";     Cap = 1; Base = "v"; Shift = "V" }
            "31" = @{ VirtualKey = "K";     Cap = 1; Base = "k"; Shift = "K" }
            "32" = @{ VirtualKey = "L";     Cap = 1; Base = "l"; Shift = "L" }
        }
        foreach ($sc in $workmanMaps.Keys) {
            $keyToUpdate = $layout.Keys | Where-Object { $_.Scancode -eq $sc }
            if ($keyToUpdate) {
                $keyToUpdate.VirtualKey = $workmanMaps[$sc].VirtualKey
                $keyToUpdate.Cap        = $workmanMaps[$sc].Cap
                $keyToUpdate.Base       = $workmanMaps[$sc].Base
                $keyToUpdate.Shift      = $workmanMaps[$sc].Shift
            }
        }
    }

    # Add default registry remap placeholders (e.g. Map Caps Lock '3a' to Left Ctrl '1d', etc.)
    # The keys in RegistryRemaps are physical sources, values are targets
    return $layout
}

# Creates a brand new empty or base keyboard layout
function New-SkyscrapeLayout {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [string]$Name,

        [Parameter(Mandatory = $false, Position = 1)]
        [string]$Description = "Custom keyboard layout generated by Skyscrape",

        [Parameter(Mandatory = $false)]
        [string]$LocaleName = "en-US",

        [Parameter(Mandatory = $false)]
        [string]$LocaleId = "00000409",

        [Parameter(Mandatory = $false)]
        [ValidateSet("QWERTY", "Colemak", "Dvorak", "Workman")]
        [string]$BaseOnPreset = "QWERTY"
    )

    $layout = Get-SkyscrapeLayout -Preset $BaseOnPreset
    $layout.Name = $Name
    $layout.Description = $Description
    $layout.LocaleName = $LocaleName
    $layout.LocaleId = $LocaleId

    return $layout
}

# Compiles a Scancode Map registry byte array from registry remaps
function Get-RegistryScancodeBytes {
    param([System.Collections.IDictionary]$Remaps)

    $header = @(0,0,0,0, 0,0,0,0) # 8 bytes header
    $count = $Remaps.Count + 1    # +1 for null terminator

    $countBytes = @(
        [byte]($count -band 0xFF),
        [byte](($count -shr 8) -band 0xFF),
        [byte](($count -shr 16) -band 0xFF),
        [byte](($count -shr 24) -band 0xFF)
    )

    $mappingBytes = @()
    foreach ($src in $Remaps.Keys) {
        $tgt = $Remaps[$src]
        $srcVal = [Convert]::ToUInt16($src, 16)
        $tgtVal = [Convert]::ToUInt16($tgt, 16)

        $mappingBytes += @(
            [byte]($tgtVal -band 0xFF),
            [byte](($tgtVal -shr 8) -band 0xFF),
            [byte]($srcVal -band 0xFF),
            [byte](($srcVal -shr 8) -band 0xFF)
        )
    }

    $terminator = @(0,0,0,0)
    return [byte[]]($header + $countBytes + $mappingBytes + $terminator)
}

# Generates Microsoft Keyboard Layout Creator (.klc) file content
function Get-KlcFileContent {
    param([object]$Layout)

    $sb = [System.Text.StringBuilder]::new()
    $safeName = $Layout.Name -replace '[^a-zA-Z0-9_]', ''
    if ($safeName.Length -gt 8) { $safeName = $safeName.Substring(0, 8) }

    [void]$sb.AppendLine("KBD`t$safeName`t`"$($Layout.Description)`"")
    [void]$sb.AppendLine("COPYRIGHT`t`"(c) 2026 Perseu`"")
    [void]$sb.AppendLine("COMPANY`t`"Perseu`"")
    [void]$sb.AppendLine("LOCALENAME`t`"$($Layout.LocaleName)`"")
    [void]$sb.AppendLine("LOCALEID`t`"$($Layout.LocaleId)`"")
    [void]$sb.AppendLine("VERSION`t1.0")
    [void]$sb.AppendLine()
    [void]$sb.AppendLine("SHIFTSTATE")
    [void]$sb.AppendLine("0`t//Column 4")
    [void]$sb.AppendLine("1`t//Column 5 : Shft")
    [void]$sb.AppendLine("6`t//Column 6 : Ctrl Alt")
    [void]$sb.AppendLine("7`t//Column 7 : Shft Ctrl Alt")
    [void]$sb.AppendLine()
    [void]$sb.AppendLine("LAYOUT`t;an extra '@' at the end is a dead key")
    [void]$sb.AppendLine("//SC`tVK_`t`tCap`t0`t1`t6`t7")
    [void]$sb.AppendLine("//--`t----`t`t---`t----`t----`t----`t----")

    foreach ($key in $Layout.Keys) {
        if ($key.VirtualKey -eq "SPACE") { continue } # Space is usually handled in custom sections or simple layout row
        $sc = $key.Scancode
        $vk = $key.VirtualKey
        $cap = $key.Cap
        $b = ConvertTo-HexUnicode $key.Base
        $s = ConvertTo-HexUnicode $key.Shift
        $a = ConvertTo-HexUnicode $key.AltGr
        $sa = ConvertTo-HexUnicode $key.ShiftAltGr

        # Format spacing to align KLC beautifully
        $vkPad = $vk
        if ($vkPad.Length -lt 12) { $vkPad = $vkPad + ("`t" * [int]([math]::Ceiling((12 - $vkPad.Length) / 4))) }

        [void]$sb.AppendLine("$sc`t$vk`t$cap`t$b`t$s`t$a`t$sa")
    }

    # Add space key explicitly
    [void]$sb.AppendLine("39`tSPACE`t`t0`t0020`t0020`t-1`t-1")
    [void]$sb.AppendLine()

    # KEYNAME block
    [void]$sb.AppendLine("KEYNAME")
    [void]$sb.AppendLine("01`tEsc")
    [void]$sb.AppendLine("0e`tBackspace")
    [void]$sb.AppendLine("0f`tTab")
    [void]$sb.AppendLine("1c`tEnter")
    [void]$sb.AppendLine("1d`tCtrl")
    [void]$sb.AppendLine("2a`tShift")
    [void]$sb.AppendLine("36`t`"Right Shift`"")
    [void]$sb.AppendLine("37`t`"Num *`"")
    [void]$sb.AppendLine("38`tAlt")
    [void]$sb.AppendLine("39`tSpace")
    [void]$sb.AppendLine("3a`t`"Caps Lock`"")
    [void]$sb.AppendLine("3b`tF1")
    [void]$sb.AppendLine("3c`tF2")
    [void]$sb.AppendLine("3d`tF3")
    [void]$sb.AppendLine("3e`tF4")
    [void]$sb.AppendLine("3f`tF5")
    [void]$sb.AppendLine("40`tF6")
    [void]$sb.AppendLine("41`tF7")
    [void]$sb.AppendLine("42`tF8")
    [void]$sb.AppendLine("43`tF9")
    [void]$sb.AppendLine("44`tF10")
    [void]$sb.AppendLine("45`tPause")
    [void]$sb.AppendLine("46`t`"Scroll Lock`"")
    [void]$sb.AppendLine()

    # KEYNAME_EXT block
    [void]$sb.AppendLine("KEYNAME_EXT")
    [void]$sb.AppendLine("1c`t`"Num Enter`"")
    [void]$sb.AppendLine("1d`t`"Right Ctrl`"")
    [void]$sb.AppendLine("35`t`"Num /`"")
    [void]$sb.AppendLine("37`t`"Prnt Scrn`"")
    [void]$sb.AppendLine("38`t`"Right Alt`"")
    [void]$sb.AppendLine("45`t`"Num Lock`"")
    [void]$sb.AppendLine("46`tBreak")
    [void]$sb.AppendLine("47`tHome")
    [void]$sb.AppendLine("48`tUp")
    [void]$sb.AppendLine("49`t`"Page Up`"")
    [void]$sb.AppendLine("4b`tLeft")
    [void]$sb.AppendLine("4d`tRight")
    [void]$sb.AppendLine("4f`tEnd")
    [void]$sb.AppendLine("50`tDown")
    [void]$sb.AppendLine("51`t`"Page Down`"")
    [void]$sb.AppendLine("52`tInsert")
    [void]$sb.AppendLine("53`tDelete")
    [void]$sb.AppendLine("5b`t`"Left Windows`"")
    [void]$sb.AppendLine("5c`t`"Right Windows`"")
    [void]$sb.AppendLine("5d`tApplication")
    [void]$sb.AppendLine()

    [void]$sb.AppendLine("LANGUAGENAMES")
    [void]$sb.AppendLine("0409`t`"English (United States)`"")
    [void]$sb.AppendLine()

    [void]$sb.AppendLine("DESCRIPTIONS")
    [void]$sb.AppendLine("0409`t`"$($Layout.Description)`"")
    [void]$sb.AppendLine()

    [void]$sb.AppendLine("ENDKBD")
    return $sb.ToString()
}

# Export keyboard layout to different file formats
function Export-SkyscrapeLayout {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [object]$Layout,

        [Parameter(Mandatory = $true, Position = 1)]
        [string]$Path,

        [Parameter(Mandatory = $false)]
        [ValidateSet("KLC", "REG", "PS1")]
        [string]$Format = "KLC",

        [Parameter(Mandatory = $false)]
        [switch]$Apply
    )

    $parentDir = Split-Path -Path $Path -Parent
    if ($parentDir -and !(Test-Path -Path $parentDir)) {
         New-Item -ItemType Directory -Path $parentDir -Force | Out-Null
    }

    if ($Format -eq "REG") {
        # Compile Registry Scancode Map bytes
        $bytes = Get-RegistryScancodeBytes -Remaps $Layout.RegistryRemaps

        # Build hex string for .reg file
        $hexStr = ($bytes | ForEach-Object { "{0:x2}" -f $_ }) -join ","

        $regContent = @"
Windows Registry Editor Version 5.00

; Keyboard layout remapping via Scancode Map
; Created using Skyscrape for PowerShell
; Layout: $($Layout.Name)
; Description: $($Layout.Description)

[HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Keyboard Layout]
"Scancode Map"=hex:$hexStr
"@
        Set-Content -Path $Path -Value $regContent -Encoding utf8
        Write-Verbose "Exported Registry Scancode Map file successfully to $Path"

        if ($Apply) {
            Write-Host "Attempting to apply Scancode Map directly to Registry..." -ForegroundColor Cyan
            try {
                if ([Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
                    $regPath = "HKLM:\SYSTEM\CurrentControlSet\Control\Keyboard Layout"
                    Set-ItemProperty -Path $regPath -Name "Scancode Map" -Value $bytes -Force
                    Write-Host "Registry Scancode Map updated successfully! Reboot is required for changes to take effect." -ForegroundColor Green
                } else {
                    Write-Warning "Administrator privileges required to apply registry modifications directly."
                }
            } catch {
                Write-Warning "Failed to set Registry Scancode Map: $($_.Exception.Message)"
            }
        }
    }
    elseif ($Format -eq "KLC") {
        $klcContent = Get-KlcFileContent -Layout $Layout
        # MSKLC expects UTF-16 LE with BOM. "Unicode" in PowerShell translates to UTF-16 LE with BOM.
        $klcContent | Out-File -FilePath $Path -Encoding unicode -Force
        Write-Verbose "Exported MSKLC layout file successfully to $Path"
    }
    elseif ($Format -eq "PS1") {
        # Generates an interactive testing script representing the mapping
        $remapHash = @{}
        foreach ($key in $Layout.Keys) {
            $remapHash[$key.Base] = $key.Base
            # Map shift states too
            if ($key.Base -and $key.Shift) {
                $remapHash[$key.Shift] = $key.Shift
            }
        }

        $psContent = @"
# Standalone Keyboard Translation script generated by Skyscrape for PowerShell
# Layout: $($Layout.Name)
# Description: $($Layout.Description)

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Skyscrape Portable Key Emulator Active" -ForegroundColor Yellow
Write-Host "Layout: $($Layout.Name)" -ForegroundColor Cyan
Write-Host "Press [ESC] at any time to exit the emulator." -ForegroundColor White
Write-Host "==========================================" -ForegroundColor Cyan

# Let's run a portable testing hook
`$Running = `$true
while (`$Running) {
    if ([Console]::KeyAvailable) {
        `$keyInfo = [Console]::ReadKey(`$true)
        if (`$keyInfo.Key -eq [ConsoleKey]::Escape) {
            `$Running = `$false
            break
        }

        # Simple emulation printing
        `$char = `$keyInfo.KeyChar
        # Customize mappings here or output the intercepted key description
        Write-Host "Typed key: `$char (VK: `$(`$keyInfo.Key))" -ForegroundColor Gray
    }
    Start-Sleep -Milliseconds 10
}
"@
        Set-Content -Path $Path -Value $psContent -Encoding utf8
        Write-Verbose "Exported Portable emulator script successfully to $Path"
    }
}

# Displays the gorgeous Skyscrape Logo with Beta Label
function Show-SkyscrapeLogo {
    Write-Host "      .---." -ForegroundColor Gray
    Write-Host "     /     \" -ForegroundColor Gray
    Write-Host "     | [B] |     ____  _                                                 " -ForegroundColor Gray
    Write-Host "    /| [E] |\   / ___|| | ___ _   _ ___  ___ _ __ __ _ _ __   ___  " -ForegroundColor Gray
    Write-Host "   / | [T] | \  \___ \| |/ / | | | / __|/ __| '__/ _` | '_ \ / _ \ " -ForegroundColor Gray
    Write-Host "  /__| [A] |__\  ___) |   <| |_| \__ \ (__| | | (_| | |_) |  __/ " -ForegroundColor Gray
    Write-Host " |             ||____/|_|\_\\__, |___/\___|_|  \__,_| .__/ \___| " -ForegroundColor Gray
    Write-Host " |   _     _   |            |___/                   |_|          " -ForegroundColor Gray
    Write-Host " |  [_]   [_]  |  ===============================================" -ForegroundColor Yellow
    Write-Host " |  [_]   [_]  |           KEYBOARD LAYOUT GENERATOR" -ForegroundColor Cyan
    Write-Host " |             |  ===============================================" -ForegroundColor Yellow
    Write-Host " ================================================================" -ForegroundColor Gray
}

# Helper to draw the keyboard ASCII layout
function Show-KeyboardLayoutRepresentation {
    param(
        [object]$Layout,
        [string]$State = "Base"
    )

    # Key lookup helper inside the drawer
    function Get-KeyChar {
        param($ly, $sc, $st)
        $keyObj = $ly.Keys | Where-Object { $_.Scancode -eq $sc }
        if ($null -eq $keyObj) { return " " }
        if ($st -eq "Shift") { $val = $keyObj.Shift }
        elseif ($st -eq "AltGr") { $val = $keyObj.AltGr }
        else { $val = $keyObj.Base }

        if ($val -eq "-1" -or $null -eq $val) { return "?" }
        return $val
    }

    $k29 = Get-KeyChar $Layout "29" $State
    $k02 = Get-KeyChar $Layout "02" $State
    $k03 = Get-KeyChar $Layout "03" $State
    $k04 = Get-KeyChar $Layout "04" $State
    $k05 = Get-KeyChar $Layout "05" $State
    $k06 = Get-KeyChar $Layout "06" $State
    $k07 = Get-KeyChar $Layout "07" $State
    $k08 = Get-KeyChar $Layout "08" $State
    $k09 = Get-KeyChar $Layout "09" $State
    $k0a = Get-KeyChar $Layout "0a" $State
    $k0b = Get-KeyChar $Layout "0b" $State
    $k0c = Get-KeyChar $Layout "0c" $State
    $k0d = Get-KeyChar $Layout "0d" $State

    $k10 = Get-KeyChar $Layout "10" $State
    $k11 = Get-KeyChar $Layout "11" $State
    $k12 = Get-KeyChar $Layout "12" $State
    $k13 = Get-KeyChar $Layout "13" $State
    $k14 = Get-KeyChar $Layout "14" $State
    $k15 = Get-KeyChar $Layout "15" $State
    $k16 = Get-KeyChar $Layout "16" $State
    $k17 = Get-KeyChar $Layout "17" $State
    $k18 = Get-KeyChar $Layout "18" $State
    $k19 = Get-KeyChar $Layout "19" $State
    $k1a = Get-KeyChar $Layout "1a" $State
    $k1b = Get-KeyChar $Layout "1b" $State
    $k2b = Get-KeyChar $Layout "2b" $State

    $k1e = Get-KeyChar $Layout "1e" $State
    $k1f = Get-KeyChar $Layout "1f" $State
    $k20 = Get-KeyChar $Layout "20" $State
    $k21 = Get-KeyChar $Layout "21" $State
    $k22 = Get-KeyChar $Layout "22" $State
    $k23 = Get-KeyChar $Layout "23" $State
    $k24 = Get-KeyChar $Layout "24" $State
    $k25 = Get-KeyChar $Layout "25" $State
    $k26 = Get-KeyChar $Layout "26" $State
    $k27 = Get-KeyChar $Layout "27" $State
    $k28 = Get-KeyChar $Layout "28" $State

    $k2c = Get-KeyChar $Layout "2c" $State
    $k2d = Get-KeyChar $Layout "2d" $State
    $k2e = Get-KeyChar $Layout "2e" $State
    $k2f = Get-KeyChar $Layout "2f" $State
    $k30 = Get-KeyChar $Layout "30" $State
    $k31 = Get-KeyChar $Layout "31" $State
    $k32 = Get-KeyChar $Layout "32" $State
    $k33 = Get-KeyChar $Layout "33" $State
    $k34 = Get-KeyChar $Layout "34" $State
    $k35 = Get-KeyChar $Layout "35" $State

    Write-Host "┌───┬───┬───┬───┬───┬───┬───┬───┬───┬───┬───┬───┬───┬───────┐" -ForegroundColor White
    Write-Host "│ $k29 │ $k02 │ $k03 │ $k04 │ $k05 │ $k06 │ $k07 │ $k08 │ $k09 │ $k0a │ $k0b │ $k0c │ $k0d │ BACK  │" -ForegroundColor White
    Write-Host "├───┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─────┤" -ForegroundColor White
    Write-Host "│ TAB │ $k10 │ $k11 │ $k12 │ $k13 │ $k14 │ $k15 │ $k16 │ $k17 │ $k18 │ $k19 │ $k1a │ $k1b │ $k2b  │" -ForegroundColor White
    Write-Host "├─────┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴─────┤" -ForegroundColor White
    Write-Host "│ CAPS │ $k1e │ $k1f │ $k20 │ $k21 │ $k22 │ $k23 │ $k24 │ $k25 │ $k26 │ $k27 │ $k28 │ ENTER  │" -ForegroundColor White
    Write-Host "├──────┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴────────┤" -ForegroundColor White
    Write-Host "│ SHIFT  │ $k2c │ $k2d │ $k2e │ $k2f │ $k30 │ $k31 │ $k32 │ $k33 │ $k34 │ $k35 │  SHIFT   │" -ForegroundColor White
    Write-Host "├──────┬─┴──┬┴───┴───┴───┴───┴───┴───┴───┬┴───┼───┴┬─────────┤" -ForegroundColor White
    Write-Host "│ CTRL │WIN │ ALT    [       SPACE       ] Alt │WIN │  CTRL   │" -ForegroundColor White
    Write-Host "└──────┴────┴─────────────────────────────┴────┴────┴─────────┘" -ForegroundColor White
}

# Interactive terminal editor for keyboard layouts
function Edit-SkyscrapeLayout {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false, Position = 0)]
        [object]$Layout,

        # Supports non-interactive test scenarios
        [Parameter(Mandatory = $false)]
        [string[]]$MockInputs = @()
    )

    if ($null -eq $Layout) {
        $Layout = Get-SkyscrapeLayout -Preset "QWERTY"
    }

    $state = "Base"
    $running = $true
    $mockIndex = 0

    # Helper for getting console input or mock values
    function Get-EditorInput {
        param([string]$Prompt)
        if ($mockIndex -lt $MockInputs.Length) {
            $val = $MockInputs[$mockIndex]
            $mockIndex++
            Write-Host "$Prompt $val (Mocked)" -ForegroundColor Yellow
            return $val
        }
        return Read-Host -Prompt $Prompt
    }

    while ($running) {
        Clear-Host
        Show-SkyscrapeLogo
        Write-Host "Layout Name: $($Layout.Name)" -ForegroundColor Cyan
        Write-Host "Description: $($Layout.Description)" -ForegroundColor DarkCyan
        Write-Host "Active View Layer: $state" -ForegroundColor Yellow
        Write-Host ""

        # Print current registry remaps if any
        if ($Layout.RegistryRemaps.Count -gt 0) {
            $remapDesc = @()
            foreach ($key in $Layout.RegistryRemaps.Keys) {
                $remapDesc += "$key -> $($Layout.RegistryRemaps[$key])"
            }
            Write-Host "Custom Registry Remaps: $($remapDesc -join ', ')" -ForegroundColor DarkYellow
            Write-Host ""
        }

        Show-KeyboardLayoutRepresentation -Layout $Layout -State $state
        Write-Host ""
        Write-Host "Options:" -ForegroundColor White
        Write-Host "  [V] Toggle View State Layer (Base / Shift / AltGr)" -ForegroundColor Gray
        Write-Host "  [R] Remap a Key character" -ForegroundColor Gray
        Write-Host "  [S] Swap Two Keys" -ForegroundColor Gray
        Write-Host "  [K] Registry Remap (e.g. Map CapsLock to Ctrl)" -ForegroundColor Gray
        Write-Host "  [T] Load Preset Layout Template" -ForegroundColor Gray
        Write-Host "  [E] Export & Save Layout File" -ForegroundColor Gray
        Write-Host "  [Q] Save and Exit" -ForegroundColor Gray
        Write-Host ""

        $choice = Get-EditorInput "Choose option"
        if ([string]::IsNullOrEmpty($choice)) {
            if ($mockIndex -ge $MockInputs.Length -and $MockInputs.Length -gt 0) {
                break
            }
            continue
        }

        switch ($choice.ToUpper().Trim()) {
            "V" {
                if ($state -eq "Base") { $state = "Shift" }
                elseif ($state -eq "Shift") { $state = "AltGr" }
                else { $state = "Base" }
            }
            "R" {
                $vkInput = Get-EditorInput "Enter the Virtual Key or character to remap (e.g. Q, A, ;)"
                $targetChar = Get-EditorInput "Enter the new character for layer '$state'"

                # Find key matching physical key standard base representation or VK
                $keyToRemap = $Layout.Keys | Where-Object {
                    $_.VirtualKey -eq $vkInput -or $_.Base -eq $vkInput -or $_.Shift -eq $vkInput
                } | Select-Object -First 1

                if ($keyToRemap) {
                    if ($state -eq "Shift") { $keyToRemap.Shift = $targetChar }
                    elseif ($state -eq "AltGr") { $keyToRemap.AltGr = $targetChar }
                    else { $keyToRemap.Base = $targetChar }
                    Write-Host "Remapped successfully!" -ForegroundColor Green
                } else {
                    Write-Host "Key not found!" -ForegroundColor Red
                }
                Start-Sleep -Seconds 1
            }
            "S" {
                $keyA = Get-EditorInput "Enter First Key character / Virtual Key (e.g. Q)"
                $keyB = Get-EditorInput "Enter Second Key character / Virtual Key (e.g. W)"

                $keyObjA = $Layout.Keys | Where-Object { $_.VirtualKey -eq $keyA -or $_.Base -eq $keyA } | Select-Object -First 1
                $keyObjB = $Layout.Keys | Where-Object { $_.VirtualKey -eq $keyB -or $_.Base -eq $keyB } | Select-Object -First 1

                if ($keyObjA -and $keyObjB) {
                    # Swap all layers
                    $tempBase = $keyObjA.Base; $keyObjA.Base = $keyObjB.Base; $keyObjB.Base = $tempBase
                    $tempShift = $keyObjA.Shift; $keyObjA.Shift = $keyObjB.Shift; $keyObjB.Shift = $tempShift
                    $tempAltGr = $keyObjA.AltGr; $keyObjA.AltGr = $keyObjB.AltGr; $keyObjB.AltGr = $tempAltGr
                    $tempShiftAltGr = $keyObjA.ShiftAltGr; $keyObjA.ShiftAltGr = $keyObjB.ShiftAltGr; $keyObjB.ShiftAltGr = $tempShiftAltGr

                    Write-Host "Swapped keys successfully!" -ForegroundColor Green
                } else {
                    Write-Host "One or both keys not found!" -ForegroundColor Red
                }
                Start-Sleep -Seconds 1
            }
            "K" {
                Write-Host "Standard Scancodes: CapsLock=3a, LeftCtrl=1d, Escape=01, LeftAlt=38" -ForegroundColor DarkGray
                $srcSc = Get-EditorInput "Enter SOURCE physical scancode (hex, e.g. 3a)"
                $tgtSc = Get-EditorInput "Enter TARGET physical scancode (hex, e.g. 1d, or 00 to disable)"

                if ($srcSc -and $tgtSc) {
                    $Layout.RegistryRemaps[$srcSc] = $tgtSc
                    Write-Host "Registry remap added! ($srcSc -> $tgtSc)" -ForegroundColor Green
                } else {
                    Write-Host "Invalid scancodes." -ForegroundColor Red
                }
                Start-Sleep -Seconds 1
            }
            "T" {
                $tmpl = Get-EditorInput "Enter template name (QWERTY, Colemak, Dvorak, Workman)"
                try {
                    $newLayout = Get-SkyscrapeLayout -Preset $tmpl
                    $Layout.Keys = $newLayout.Keys
                    $Layout.Name = $newLayout.Name
                    $Layout.Description = $newLayout.Description
                    Write-Host "Loaded template '$tmpl' successfully!" -ForegroundColor Green
                } catch {
                    Write-Host "Error loading template." -ForegroundColor Red
                }
                Start-Sleep -Seconds 1
            }
            "E" {
                $fmt = Get-EditorInput "Enter format (KLC, REG, PS1)"
                $outPath = Get-EditorInput "Enter output file path (e.g. ./custom_layout.klc)"

                try {
                    Export-SkyscrapeLayout -Layout $Layout -Path $outPath -Format $fmt.ToUpper()
                    Write-Host "Layout exported successfully to $outPath!" -ForegroundColor Green
                } catch {
                    Write-Host "Error exporting layout: $($_.Exception.Message)" -ForegroundColor Red
                }
                Start-Sleep -Seconds 2
            }
            "Q" {
                $running = $false
            }
            Default {
                if ($mockIndex -ge $MockInputs.Length -and $MockInputs.Length -gt 0) {
                    $running = $false
                }
            }
        }
    }

    return $Layout
}

Export-ModuleMember -Function Get-SkyscrapeLayout, New-SkyscrapeLayout, ConvertTo-HexUnicode, Export-SkyscrapeLayout, Get-RegistryScancodeBytes, Get-KlcFileContent, Show-SkyscrapeLogo, Edit-SkyscrapeLayout
