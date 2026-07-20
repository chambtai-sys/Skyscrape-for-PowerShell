# Skyscrape for PowerShell Module Manifest
# (c) 2026 Perseu. Licensed under the MIT License.

@{
    # Script module or binary module associated with this manifest.
    RootModule = 'Skyscrape.psm1'

    # Version number of this module.
    ModuleVersion = '1.0.0'

    # Supported PowerShell Host Name
    CompatiblePSEditions = @('Desktop', 'Core')

    # ID used to uniquely identify this module
    GUID = '327fb18d-f5e9-4e55-9005-7f9fdfa209b5'

    # Author of this module
    Author = 'Perseu'

    # Company or vendor of this module
    CompanyName = 'Perseu'

    # Copyright statement for this module
    Copyright = 'Copyright (c) 2026 Perseu. All rights reserved.'

    # Description of the functionality provided by this module
    Description = 'Skyscrape for PowerShell: Create incredible custom keyboard layouts, export driver-level MSKLC (.klc) layouts, generate Scancode Registry remappings (.reg), and edit layouts interactively in a beautiful retro-modern console CLI with ASCII graphics.'

    # Minimum version of the PowerShell engine required by this module
    PowerShellVersion = '5.1'

    # Functions to export from this module, for best performance and auto-completion
    FunctionsToExport = @(
        'Get-SkyscrapeLayout',
        'New-SkyscrapeLayout',
        'Export-SkyscrapeLayout',
        'Edit-SkyscrapeLayout',
        'Show-SkyscrapeLogo',
        'Get-RegistryScancodeBytes',
        'Get-KlcFileContent',
        'ConvertTo-HexUnicode'
    )

    # Cmdlets to export from this module
    CmdletsToExport = @()

    # Variables to export from this module
    VariablesToExport = @()

    # Aliases to export from this module
    AliasesToExport = @()

    # Private data to pass to the module specified in RootModule
    PrivateData = @{
        PSData = @{
            Tags = @('Keyboard', 'Layout', 'Colemak', 'Dvorak', 'Workman', 'MSKLC', 'Registry', 'Scancode', 'Remap')
            LicenseUri = 'https://opensource.org/licenses/MIT'
            ProjectUri = 'https://github.com/Perseu/Skyscrape'
        }
    }
}
