# Block personal devices from the most sensitive sites

> App protection is right for daily work. For the crown jewels, the right answer is "not on this device".

## Requirement

Users may read normal company data on personal devices. They must not open Highly Confidential sites from them.

## Design

```mermaid
flowchart LR
  A[User opens site] --> B{Label has authentication context?}
  B -- No --> C[Normal policies]
  B -- Yes --> D{Compliant or hybrid joined device?}
  D -- Yes --> E[Access]
  D -- No --> F[Blocked]
```

| Step | Where | Setting |
|---|---|---|
| 1 | Entra ID, Conditional Access | Create and publish authentication context `Highly Confidential` |
| 2 | Conditional Access | New policy: target that context, grant **Require compliant device** or hybrid joined |
| 3 | Purview label, groups and sites scope | Choose the existing authentication context |
| 4 | Pilot site | Apply the label to the site |

## Know the limits

- This protects the **labeled site**. A file copied to an unlabeled site loses this gate. Encryption on the file label and DLP cover that path.
- Not all apps support authentication context. Test desktop apps, sync, mobile and any third-party tool first.
- The separate *unmanaged devices* option in a container label depends on the SharePoint app-enforced restrictions policy. Without that policy it does nothing.

## Session controls are a different tool

Defender for Cloud Apps can allow viewing and block download in the browser. Design **upload** and **download** as separate policies: scan uploads for malware, decide downloads by label. Use it for sites where reading is allowed and copying is not.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:03, SE:04 and SE:05 |
| Cloud Adoption Framework | Secure |
| Zero Trust | Verify explicitly; least privilege |
| Microsoft cloud security benchmark | Data Protection (DP), Identity Management (IM) |
| ISO/IEC 27001:2022 Annex A | A.5.12, A.8.3 |

## References

- [Labels and authentication context](https://learn.microsoft.com/purview/sensitivity-labels-teams-groups-sites)
- [Authentication context](https://learn.microsoft.com/entra/identity/conditional-access/concept-conditional-access-cloud-apps#authentication-context)
- [Session policies](https://learn.microsoft.com/defender-cloud-apps/session-policy-aad)

[Repository home](../README.md)
