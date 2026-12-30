# Block personal devices from the most sensitive sites

> Let people work from private devices, but keep the most secret sites closed to them.

## In plain words

Employees may read normal company files on a private laptop. They must not open the most secret sites from it. This guide connects two Microsoft features to do that: a label on the SharePoint site, and a sign-in rule that asks for a company-managed device. It also explains what this design does not protect.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Conditional Access | Rules in Entra ID that decide who can sign in, from where and with what proof |
| DLP | Data loss prevention: rules that stop sensitive data from leaving |
| Authentication context | A tag that connects a site or action to a stricter sign-in rule |

</details>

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
