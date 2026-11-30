# CopilotRegistryInventory

CopilotRegistryInventory est un module PowerShell en lecture seule qui inventorie les packages du registre Copilot d'un locataire. Le registre reunit les connecteurs, les agents et les skills publies dans l'organisation. L'outil interroge Microsoft Graph puis retourne des objets PowerShell. Il peut aussi produire un rapport HTML simple.

## Pourquoi maintenant

Depuis le 9 novembre 2026 les actions d'ecriture des connecteurs Copilot sont en disponibilite generale dans Copilot Chat et Cowork. Copilot peut creer, mettre a jour ou supprimer de l'information dans les applications connectees. Par defaut les outils de lecture sont au reglage Always allow tandis que les nouveaux outils d'ecriture demarrent au reglage Needs approval.

Avant de decider quels connecteurs laisser ecrire un administrateur a interet a savoir ce qui existe deja dans son locataire. Ce module dresse cet inventaire de depart.

Il n'existe pas de cmdlet dediee au reglage Needs approval. Ce reglage se change dans l'interface de clavardage sous Settings puis Sources puis Tools. Le module ne touche pas a ce reglage. Il se limite a lister le registre.

## Prerequis

- PowerShell 5.1 ou une version plus recente
- Module Microsoft.Graph installe
- Role AI Administrator sur le locataire
- Permission Microsoft Graph CopilotPackages.Read.All
- Une licence Microsoft Agent 365 pour l'API de gestion des packages selon la documentation Microsoft

L'endpoint utilise est en preversion. Traitez la sortie comme indicative puis recoupez-la avec le centre d'administration Microsoft 365.

## Installation

1. Installez le module Microsoft.Graph si ce n'est pas deja fait.

   ```powershell
   Install-Module Microsoft.Graph -Scope CurrentUser
   ```

2. Copiez le dossier du module dans un repertoire de votre choix.
3. Importez le module.

   ```powershell
   Import-Module ./CopilotRegistryInventory.psd1
   ```

## Utilisation

Lister le registre et obtenir un objet PowerShell par package.

```powershell
Get-CopilotRegistryInventory
```

Produire en plus un rapport HTML simple.

```powershell
Get-CopilotRegistryInventory -HtmlReportPath ./registre-copilot.html
```

Afficher le detail des etapes avec le flux Verbose.

```powershell
Get-CopilotRegistryInventory -Verbose
```

## Exemple de sortie

L'exemple ci-dessous est fictif. Il illustre seulement la forme de la sortie. Les champs proviennent directement de Microsoft Graph et peuvent varier selon le locataire.

```text
Nombre de packages dans le registre : 2

id          : 11111111-1111-1111-1111-111111111111
displayName : Exemple de connecteur de tickets

id          : 22222222-2222-2222-2222-222222222222
displayName : Exemple de connecteur de notes
```

## Limites connues

- L'endpoint catalog/packages est en preversion. Les champs retournes peuvent changer.
- Les capacites varient selon le connecteur et peuvent dependre de la configuration et des permissions.
- L'API de gestion des packages exige une licence Microsoft Agent 365 selon la documentation Microsoft.
- Les actions d'ecriture dans les applications Office sont presentees comme a venir au 12 novembre 2026.
- Le module est en lecture seule. Il ne modifie aucun reglage et n'ecrit dans aucun connecteur.

## Article et sources

- Article : https://trivium365.com/blog/ecriture-connecteurs-copilot-reglage-needs-approval/
- Source Microsoft : Rishabh Agrawal, Turn Copilot insights into action with connector write capabilities, Microsoft Copilot Blog, 9 novembre 2026 : https://techcommunity.microsoft.com/blog/microsoft-copilot-blog/turn-copilot-insights-into-action-with-connector-write-capabilities/4571160


## Démonstration en vidéo

https://www.youtube.com/watch?v=ag3EUOBg030
