# Microsoft Azure Cloud Administration & Security Lab

**Portfolio status: Phase 1 closed — infrastructure design, policy troubleshooting and static security assessment documented. Live deployment was not completed.**

This hands-on Azure for Students project explores Infrastructure as Code (Bicep), Azure networking and storage controls, subscription policy constraints, and static security scanning with Checkov and PSRule for Azure.

## Verified activities

| Activity | Evidence-based status |
|---|---|
| Azure CLI / Cloud Shell access | Observed in screenshots and terminal output |
| Bicep infrastructure source | Present in this repository |
| Bicep CLI v0.49.2 | Observed |
| Bicep build | Ran without visible errors in the supplied terminal output |
| Subscription region-restriction troubleshooting | Observed; `northcentralus` selected from this subscription's allowlist |
| Checkov v3.4.14 | **29 passed / 2 failed / 0 skipped** |
| PSRule v2.9.0, PSRule.Rules.Azure v1.47.0 | **31 passed / 5 failed / 0 errors**, out of 36 processed |
| Successful Azure deployment | **Not demonstrated** |
| Resource cleanup | Active-subscription resource listing returned no rows; dedicated resource group not found |
| Defender for Cloud, Microsoft Entra ID, Sentinel / KQL | Future work; not demonstrated |

**Important:** The scanner results refer to a local Bicep working copy visible in the supplied screenshots. The checked-in [`infra/main.bicep`](infra/main.bicep) is an earlier baseline and is **not represented as the exact revision scanned**. Changes in the local working copy included proposed outbound restrictions and storage hardening; that version has not been independently recovered, committed, or deployment-tested here.

## Security assessment

[Read the detailed assessment report](docs/security-assessment.md).

The visible Checkov run processed 31 checks (29 passed, 2 failed). The full identities of the two failed checks are not visible in the evidence.

An early PSRule invocation against `infra/main.bicep` processed **zero rules** because no matching rules were found for that input. A later assessment using `infra/main.bicepparam` processed **36 rules**, with **5 failures**. Two visible failures:

- **AZR-000197** — Azure.Storage.SoftDelete: blob soft-delete protection not detected.
- **AZR-000289** — Azure.Storage.ContainerSoftDelete: container soft-delete protection not detected.

The remaining three PSRule failures are not visible in the provided screenshots. No remediation success or final clean scan is claimed.

## Redacted evidence gallery

All images below were re-encoded from user-provided screenshots with permanent opaque gray blocks over account information, user-specific shell paths and other unnecessary identifying interface information. The **raw screenshots were not uploaded**.

| Evidence | What it shows |
|---|---|
| [Tool installation](screenshots/Microsoft-Windows-Azure-Aiodns-Install-redacted.png) | Python/Checkov dependency installation; personal installation paths redacted |
| [Checkov scan](screenshots/Microsoft-Windows-Azure-Checkov-Re-run-redacted.png) | Checkov v3.4.14; 29 passed, 2 failed |
| [PSRule troubleshooting](screenshots/Microsoft-Windows-Azure-Checkov-redacted.png) | No-matching-rules warning and creation of a Bicep parameters file |
| [PSRule assessment](screenshots/Microsoft-Windows-Azure-Security-Compliance-Testing-redacted.png) | 36 rules processed, 5 failed; selected findings |
| [Storage protection findings](screenshots/Microsoft-Windows-Azure-Storage-Hardening-redacted.png) | Blob and container soft-delete findings |
| [Validation tools](screenshots/Microsoft-Windows-Azure-Validation-Tools-redacted.png) | Bicep, PSRule and PSRule.Rules.Azure versions; local build command |

![Sanitized Checkov findings](screenshots/Microsoft-Windows-Azure-Checkov-Re-run-redacted.png)

![Sanitized PSRule findings](screenshots/Microsoft-Windows-Azure-Security-Compliance-Testing-redacted.png)

## Project files

- [Bicep infrastructure template](infra/main.bicep) — baseline design, **not** claimed to be the scanned hardened version.
- [PowerShell deployment helper](scripts/deploy.ps1) — deployment preview and optional apply; execution not verified.
- [Architecture](docs/architecture.md) — proposed topology, not a deployed network.
- [Azure Policy troubleshooting](docs/azure-policy-troubleshooting.md).
- [Security controls](docs/security-controls.md) — baseline controls and limitations.
- [Security assessment](docs/security-assessment.md) — findings, evidence, gaps, and follow-up.
- [Screenshot evidence handling](screenshots/README.md).

## Cost / cleanup notes

The active Azure subscription showed no resources in `az resource list`, and `rg-cloudsec-lab` was not found when checked. This supports a **no-current-resources-observed** conclusion, not a guarantee of zero historical charges across all subscriptions. Confirm the active subscription and check Cost Management for any delayed usage charges.

## Responsible scope

No permission to alter a school or organizational production Microsoft 365 / Entra tenant is implied. No VM, Sentinel workspace or paid Defender service was deployed for this phase. The repository is a documented learning project; live security controls remain unverified.

### Microsoft references

- [Bicep documentation](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/)
- [Network security groups](https://learn.microsoft.com/en-us/azure/virtual-network/network-security-groups-overview)
- [Azure Policy](https://learn.microsoft.com/en-us/azure/governance/policy/)
