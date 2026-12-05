# Proposed architecture

```mermaid
flowchart TD
  A[Azure for Students subscription] --> P[Region restriction policy]
  A --> R[Dedicated lab resource group]
  R --> V[VNet 10.20.0.0/16]
  V --> S[Workload subnet 10.20.1.0/24]
  R --> N[Network security group]
  N --> S
  R --> T[StorageV2 Standard LRS]
```

Logical design only; not a verified deployed topology. Storage is separate from the subnet. No VM, private endpoint or Sentinel workspace is created by the initial template.
