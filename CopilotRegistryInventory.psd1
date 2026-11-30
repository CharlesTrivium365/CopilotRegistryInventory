@{
    RootModule        = 'CopilotRegistryInventory.psm1'
    ModuleVersion     = '1.0.0'
    GUID              = 'b3f1c2d4-5e6a-47b8-9c0d-1e2f3a4b5c6d'
    Author            = 'Charles Jenkins'
    CompanyName       = 'Charles Jenkins'
    Copyright         = '(c) 2026 Charles Jenkins'
    Description       = 'Module PowerShell en lecture seule qui inventorie les packages du registre Copilot dans un locataire via Microsoft Graph.'
    PowerShellVersion = '5.1'
    FunctionsToExport = @('Get-CopilotRegistryInventory')
    CmdletsToExport   = @()
    VariablesToExport = @()
    AliasesToExport   = @()
    PrivateData = @{
        PSData = @{
            Tags       = @('Copilot', 'Microsoft365', 'MicrosoftGraph', 'Inventory', 'ReadOnly')
            ProjectUri = 'https://trivium365.com/blog/ecriture-connecteurs-copilot-reglage-needs-approval/'
        }
    }
}
