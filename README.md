# Microsoft Azure Cloud Administration & Security Lab

Hands-on portfolio project focused on Azure infrastructure, security controls, Infrastructure as Code and security operations using Azure for Students.

**Status: In progress — infrastructure redeployment pending.**

## Objectives
- Deploy a VNet, subnet, NSG and storage account using Bicep.
- Investigate Azure Policy restrictions and validate deployments.
- Review Microsoft Entra ID and Defender for Cloud.
- Explore Microsoft Sentinel and KQL where permissions, licensing and budget permit.

## Progress
| Activity | Status |
|---|---|
| Azure CLI and subscription access | Observed |
| Local Bicep template created | Observed |
| Region-policy deployment failure investigated | Observed |
| Approved regions retrieved; North Central US selected | Observed |
| Bicep compilation and deployment preview | Pending confirmation |
| Successful infrastructure deployment and security validation | Pending |
| Entra ID, Defender for Cloud, Sentinel and KQL | Planned |

## Repository
- [Bicep infrastructure](infra/main.bicep)
- [PowerShell deployment script](scripts/deploy.ps1)
- [Architecture](docs/architecture.md)
- [Azure Policy troubleshooting](docs/azure-policy-troubleshooting.md)
- [Security controls and evidence handling](docs/security-controls.md)

## Deployment workflow
Prerequisites: Azure CLI, Bicep CLI through Azure CLI, PowerShell, an authorized subscription and a dedicated lab resource group. Confirm subscription policy and budget first.

```powershell
$location = 'northcentralus' # Example from this lab; verify your own allowlist
$suffix = [guid]::NewGuid().ToString('N').Substring(0,8)
az group create --name rg-cloudsec-lab --location $location
./scripts/deploy.ps1 -Location $location -Suffix $suffix
# After reviewing preview and costs, explicitly opt in:
./scripts/deploy.ps1 -Location $location -Suffix $suffix -Apply
```

Verify the active subscription before creating resources. Reuse the same suffix for repeat deployments; storage names must be globally unique. The script and template have been reviewed but not execution-tested here.

## Cost and cleanup
Review Azure pricing and usage; budget alerts are not hard spending caps. When finished, verify that the resource group contains only disposable lab resources before deleting it using Azure Portal or Azure CLI. Do not delete shared resources.

## Privacy
Published evidence uses redacted identifiers. Raw screenshots, credentials and subscription-specific configuration must not be committed. No screenshots are included yet.

## References
- [Azure Bicep documentation](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/)
- [Azure Policy documentation](https://learn.microsoft.com/en-us/azure/governance/policy/)
- [Network security groups](https://learn.microsoft.com/en-us/azure/virtual-network/network-security-groups-overview)
