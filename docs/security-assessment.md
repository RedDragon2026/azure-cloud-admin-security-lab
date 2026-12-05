# Phase 1 — Infrastructure as Code Security Assessment

**Assessment type:** Evidence-based review of static checks and Azure CLI terminal output  
**Project:** Microsoft Azure Cloud Administration & Security Lab  
**Assessment status:** Completed as an evidence review; unresolved static findings remain. No successful live Azure deployment was demonstrated.  
**Evidence:** Six supplied Azure Cloud Shell screenshots and earlier shared terminal output. Raw scanner JSON/SARIF, full rule lists, deployed-resource evidence, and a complete snapshot of the final local Bicep file were not provided.

## Executive summary

The screenshots show a Bicep build command completing without visible errors, installation and use of static analysis tools, an initial invalid PSRule input selection followed by a valid parameter-file assessment, and unresolved storage protection recommendations. The results are **test-specific pass counts**, not a measure of security compliance in a running environment.

| Tool/test | Version visible | Passed | Failed | Skipped/errors | Interpretation |
|---|---|---:|---:|---|---|
| Checkov | 3.4.14 | 29 | 2 | 0 skipped | 31 checks; two failures not identified by the visible portion |
| PSRule for Azure | PSRule 2.9.0; Azure rules 1.47.0 | 31 | 5 | 0 errors | 36 rules; two failure details visible |
| Bicep build | 0.49.2 | — | — | No errors shown | Local template compiled without visible diagnostics; no deployment success inferred |

Pass fractions: **Checkov 29/31 (93.5%)** and **PSRule 31/36 (86.1%)**. These are descriptive check rates, not certification or cloud security scores.

## Method and tool usage

### Bicep

The command `az bicep build --file ./infra/main.bicep` appears in the terminal screenshots and returns to a prompt without visible diagnostics. `az bicep lint --file ./infra/main.bicep` also appears without a visible error. No authoritative exit-code capture, template deployment result, or complete output is shown.

### Checkov

A captured scan against `./infra/main.bicep` with the `bicep` framework reports:
- **Passed checks: 29**
- **Failed checks: 2**
- **Skipped checks: 0**

Visible passed examples relate to restricting inbound access for VNC, MySQL, SMB/CIFS, RDP and SQL Server ports. The two failed check IDs are **not visible in the supplied screenshots**, so their details and remediation cannot be inferred.

### PSRule for Azure

An initial command `Assert-PSRule -Module PSRule.Rules.Azure -InputPath ./infra/main.bicep` emitted **"no matching rules were found"** and showed `Rules processed: 0`. That attempt must **not** be counted as a successful security assessment.

A later command using `./infra/main.bicepparam` reports:
- **Rules processed: 36**
- **Failed: 5**
- **Errored: 0**
- **Passed by subtraction: 31**

The later run is the source of the reported PSRule check results.

## Identified findings

### AZR-000197 — Azure.Storage.SoftDelete — failed

Visible PSRule recommendation: enable blob soft-delete protection.

Visible reason: **"A sub-resource of type 'Microsoft.Storage/storageAccounts/blobServices' has not been specified."**

**Interpretation:** The assessment input did not expose a blob-service resource configuration satisfying the rule. This does **not** establish that a real deployed account lacked protection, because no live deployment is confirmed and the complete scanned Bicep revision is unavailable.

**Recommended next action:** On the exact Bicep revision being assessed, define/verify the blob service and its `deleteRetentionPolicy`; rerun the correct PSRule parameter-file assessment and retain machine-readable results.

### AZR-000289 — Azure.Storage.ContainerSoftDelete — failed

Visible recommendation: enable container soft-delete protection.

The screenshot gives the same missing blob-service subresource reason.

**Recommended next action:** Define/verify `containerDeleteRetentionPolicy` on the blob-service resource and rerun PSRule on the same exact source revision.

### Three other PSRule failures — unknown

The final counter reports **five** failed rules, but only the two IDs above are visible. Do not assign names or claim remediation for the remaining three.

### Two Checkov failures — unknown

The visible scan summary reports two failures but does not show which check IDs failed. Do not label them as specific security issues without the full scan output.

## Repository versus local scanned configuration

This repository contains an **earlier Bicep baseline** at `infra/main.bicep`. Its storage account defines HTTPS, minimum TLS 1.2 and disabled anonymous blob access, but still sets `publicNetworkAccess: 'Enabled'` and does not define a blob-service soft-delete child resource.

Later user-shared local Bicep text described a hardened variation with outbound controls, `publicNetworkAccess: 'Disabled'`, disabled Shared Key authentication, and both blob/container soft-delete settings. The screenshots do **not** conclusively demonstrate which exact code revision and parameter values Checkov and PSRule consumed. In particular, the visible PSRule missing-subresource message must not be used to assert that the later hardening was proven effective or ineffective.

**Conclusion:** Treat the scans as historical evidence of local development; do not attach their pass counts as a test certificate for the current GitHub Bicep file.

## Azure Policy and cost/cleanup

Earlier terminal evidence showed a system-assigned **Allowed resource deployment regions** Azure Policy blocking initial attempted deployment. The observed allowed regions were `norwayeast`, `canadacentral`, `mexicocentral`, `northcentralus`, and `denmarkeast`; `northcentralus` was chosen for a prospective redeployment.

Later `az resource list` produced no listed resources in the active subscription and `az resource list --resource-group rg-cloudsec-lab` returned `ResourceGroupNotFound`. These observations support lab closeout with **no currently visible lab infrastructure**, not a guarantee of zero historical or cross-subscription charges. Cost Management remains the source for billing verification.

## Evidence and privacy

The six images in `screenshots/` are **re-encoded PNGs**. Permanent opaque gray rectangles cover the Azure account/billing header and visible user-specific terminal paths. The package-install screenshot additionally conceals nonessential local installation path warnings. Source screenshots were not committed.

No visible credentials, tokens or unredacted subscription identifiers are intentionally included. The review is a manual visual check; do not treat it as a forensic secrets scan.

## Evidence links

1. [Dependency/tool installation](../screenshots/Microsoft-Windows-Azure-Aiodns-Install-redacted.png)
2. [Checkov scan output](../screenshots/Microsoft-Windows-Azure-Checkov-Re-run-redacted.png)
3. [Initial PSRule input error](../screenshots/Microsoft-Windows-Azure-Checkov-redacted.png)
4. [PSRule result summary](../screenshots/Microsoft-Windows-Azure-Security-Compliance-Testing-redacted.png)
5. [Storage soft-delete findings](../screenshots/Microsoft-Windows-Azure-Storage-Hardening-redacted.png)
6. [Tool versions and Bicep build](../screenshots/Microsoft-Windows-Azure-Validation-Tools-redacted.png)

## Closure and follow-up

**Phase 1 closed:** Design and source documentation, region-policy troubleshooting, initial static assessment, and observed cleanup. **Deferred:** Resolve all seven reported failed static checks, align the tested source revision with the repository, run an authoritative Bicep validation and `what-if`, deploy only if desired and budgeted, and verify any deployed controls. Never present undeployed controls as active safeguards.
