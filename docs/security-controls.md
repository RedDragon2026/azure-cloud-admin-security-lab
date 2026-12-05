# Intended security controls

Defined in the proposed template; live enforcement remains unverified.

- Subnet-associated NSG with explicit Internet inbound deny at priority 100. Azure also provides a default inbound deny rule.
- Private RFC 1918 VNet and subnet ranges; no VM or public IP.
- Storage: anonymous blob access disabled, HTTPS required, minimum TLS 1.2, Standard LRS.
- Storage public network access remains enabled; this is not private endpoint isolation. Do not upload sensitive data.
- Tags support inventory and cost tracking.
- Entra ID, Defender for Cloud and optional Sentinel/KQL are planned, subject to permissions, licensing and cost. Do not modify a school production tenant without authorization.

## Evidence handling
Remove subscription and tenant IDs, emails, object IDs, tokens, keys, actual storage names and identifying resource IDs before publication. Use opaque gray rectangles for screenshots, flatten the image and inspect the exported pixels. Never commit raw evidence or credentials; .gitignore is not a security boundary.
