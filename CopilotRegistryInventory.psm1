#Requires -Modules Microsoft.Graph

function Get-CopilotRegistryInventory {
    <#
    .SYNOPSIS
        Inventorie en lecture seule les packages du registre Copilot d'un locataire.

    .DESCRIPTION
        Get-CopilotRegistryInventory interroge Microsoft Graph pour lister les packages
        du registre Copilot d'un locataire. Le registre reunit les connecteurs, les agents
        et les skills publies dans l'organisation.

        La fonction se connecte a Microsoft Graph avec la permission CopilotPackages.Read.All,
        appelle l'endpoint catalog/packages en lecture seule puis retourne un objet PowerShell
        par package. Aucun appel de modification n'est effectue.

        L'endpoint catalog/packages est en preversion. L'API de gestion des packages exige une
        licence Microsoft Agent 365 selon la documentation Microsoft. Le role AI Administrator
        est requis.

    .PARAMETER Scope
        Permission Microsoft Graph demandee lors de la connexion. La valeur par defaut est
        CopilotPackages.Read.All, la permission minimale documentee pour lire le registre.

    .PARAMETER HtmlReportPath
        Chemin d'un fichier HTML a produire. Lorsque ce parametre est fourni, la fonction
        ecrit un rapport HTML simple en plus de retourner les objets PowerShell.

    .EXAMPLE
        Get-CopilotRegistryInventory

        Se connecte a Microsoft Graph puis retourne un objet par package du registre Copilot.

    .EXAMPLE
        Get-CopilotRegistryInventory -HtmlReportPath ./registre-copilot.html

        Produit en plus un rapport HTML simple a l'emplacement indique.

    .EXAMPLE
        Get-CopilotRegistryInventory -Verbose

        Affiche le detail des etapes de connexion et d'appel grace au flux Verbose.

    .OUTPUTS
        System.Management.Automation.PSCustomObject

    .NOTES
        Lecture seule. La fonction ne modifie aucun reglage et n'ecrit dans aucun connecteur.
        Le reglage Needs approval des outils d'ecriture se change dans l'interface de clavardage
        sous Settings puis Sources puis Tools. Il n'existe pas de cmdlet dediee a ce reglage.

    .LINK
        https://trivium365.com/blog/ecriture-connecteurs-copilot-reglage-needs-approval/
    #>
    [CmdletBinding()]
    [OutputType([pscustomobject])]
    param(
        [Parameter()]
        [string]$Scope = 'CopilotPackages.Read.All',

        [Parameter()]
        [string]$HtmlReportPath
    )

    Write-Verbose "Connexion a Microsoft Graph avec la permission $Scope."
    Connect-MgGraph -Scopes $Scope

    $uri = 'https://graph.microsoft.com/v1.0/copilot/admin/catalog/packages'
    Write-Verbose "Appel GET en lecture seule : $uri"
    $reponse = Invoke-MgGraphRequest -Method GET -Uri $uri

    $packages = @()
    if ($reponse -and $reponse.value) {
        $packages = @($reponse.value)
    }

    Write-Information "Nombre de packages dans le registre : $($packages.Count)" -InformationAction Continue

    $resultat = foreach ($package in $packages) {
        [pscustomobject]$package
    }

    if ($PSBoundParameters.ContainsKey('HtmlReportPath')) {
        $titre = 'Inventaire du registre Copilot'
        $entete = "<h1>$titre</h1><p>Packages trouves : $($packages.Count)</p>"
        $html = $resultat | ConvertTo-Html -Title $titre -PreContent $entete
        $html | Out-File -FilePath $HtmlReportPath -Encoding utf8
        Write-Verbose "Rapport HTML ecrit : $HtmlReportPath"
    }

    $resultat
}

Export-ModuleMember -Function 'Get-CopilotRegistryInventory'
