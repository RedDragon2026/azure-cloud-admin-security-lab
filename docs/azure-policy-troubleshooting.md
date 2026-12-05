# Azure Policy troubleshooting

An attempted deployment returned InvalidTemplateDeployment and RequestDisallowedByAzure for the NSG, VNet and storage account. The subscription-level system assignment was identified as Allowed resource deployment regions (sys.regionrestriction).

```powershell
$subscriptionId = az account show --query id -o tsv
az policy assignment show --name sys.regionrestriction --scope "/subscriptions/$subscriptionId" --query parameters.listOfAllowedLocations.value -o json
```

Sanitized transcription of observed output (not a screenshot):

| Field | Value |
|---|---|
| Subscription ID | ▒▒▒▒▒▒ [REDACTED] |
| Policy instance ID | ▒▒▒▒▒▒ [REDACTED] |
| Enforcement mode | Default |
| Allowed regions | norwayeast, canadacentral, mexicocentral, northcentralus, denmarkeast |

Selected northcentralus from the observed allowlist. This list is subscription-specific. No policy bypass was attempted. Preview and successful redeployment remain pending. Region eligibility does not guarantee resource availability or quota.
