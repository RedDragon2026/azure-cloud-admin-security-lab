# Redacted Cloud Shell screenshots

These six images were created from original user-supplied Azure Cloud Shell screenshots by **permanently overwriting identifying pixels with opaque gray rectangles and re-encoding as PNG**. The originals were **not committed**.

They provide **historical terminal evidence**, not proof of cloud deployment. Screenshots may refer to a newer local Bicep revision than the `infra/main.bicep` baseline currently in the repo.

| Image | Purpose |
|---|---|
| [Installation](Microsoft-Windows-Azure-Aiodns-Install-redacted.png) | Python package installation; long path-containing warnings hidden |
| [Checkov](Microsoft-Windows-Azure-Checkov-Re-run-redacted.png) | 29 passed / 2 failed / 0 skipped |
| [PSRule input troubleshooting](Microsoft-Windows-Azure-Checkov-redacted.png) | Initial zero-rule run and creation of a `.bicepparam` file |
| [PSRule full assessment](Microsoft-Windows-Azure-Security-Compliance-Testing-redacted.png) | 36 rules, 5 failures, 0 errors |
| [Storage findings](Microsoft-Windows-Azure-Storage-Hardening-redacted.png) | Two visible soft-delete findings |
| [Validation tools](Microsoft-Windows-Azure-Validation-Tools-redacted.png) | Bicep and PSRule tooling |

See [full findings and limitations](../docs/security-assessment.md). Do not add raw screenshots to a public branch.
