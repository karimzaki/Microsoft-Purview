# Microsoft Purview

Microsoft Purview can mark a file as confidential and can stop it from being shared. Both features have limits. For example, a label can disappear when somebody saves the file in another format. This repository explains how to use labels and data loss rules together, so that one covers the weakness of the other.

## Portfolio and publishing

- [Project and concept showcase](portfolio/README.md) — curated project briefs, WordPress article outlines and LinkedIn descriptions.
- [Master portfolio catalog](https://github.com/karimzaki/Security-Architecture/blob/main/portfolio/catalog.md) — cross-repository project index and publication workflow.

Technical resources remain the source of truth. Portfolio entries are drafts for review, not claims of public release or production validation.

## Where to start

1. Agree the [four labels](sensitivity-labels/README.md).
2. Run DLP in [simulation](dlp/README.md) and tune.
3. Close the [label-loss gap](docs/label-loss-gap.md).
4. Extend to devices with [Endpoint DLP](endpoint-dlp/README.md).

## Contents

| Area | What is there |
|---|---|
| [Sensitivity labels](sensitivity-labels/README.md) | Four levels and what each one does |
| [Block personal devices from secret content](sensitivity-labels/block-byod-on-top-label.md) | Authentication context design |
| [DLP](dlp/README.md) | Pilot plan, rule logic, simulation script |
| [Label-loss gap](docs/label-loss-gap.md) | What happens on Save As, and how to catch it |
| [Endpoint DLP](endpoint-dlp/README.md) | USB, print, share, browser and unscanned files |
| [Hunting KQL](docs/hunting/README.md) | Three queries for label and data movement |

## Before you use it

Replace the values in `<ANGLE_BRACKETS>` with your own and try everything in a test environment first. The queries are checked with Microsoft's KQL parser and the scripts with the PowerShell parser (December 2026), but they have not been run in your tenant.

I write these guides from my experience with Microsoft security. The examples are general and do not describe a specific organization. I also check designs against the Well-Architected Framework, the Cloud Adoption Framework, Zero Trust and the Microsoft cloud security benchmark; [Security-Architecture](https://github.com/karimzaki/Security-Architecture) explains how.

## My other repositories

| Repository | Subject |
|---|---|
| [isoc](https://github.com/karimzaki/isoc) | SOC runbooks, hunting and practical scenarios |
| [Microsoft-Entra-ID](https://github.com/karimzaki/Microsoft-Entra-ID) | Identity, Conditional Access and privileged roles |
| [Microsoft-Intune](https://github.com/karimzaki/Microsoft-Intune) | Device hardening, remediations and BYOD |
| [Active-Directory](https://github.com/karimzaki/Active-Directory) | AD hardening and domain controller modernization |
| [Microsoft-Sentinel](https://github.com/karimzaki/Microsoft-Sentinel) | Analytics rules, cost and coverage |
| [Microsoft-Defender-XDR](https://github.com/karimzaki/Microsoft-Defender-XDR) | Exposure, custom detections and XDR operations |
| [exchangeonline](https://github.com/karimzaki/exchangeonline) | Mail security and migrations |
| [Security-Automation](https://github.com/karimzaki/Security-Automation) | Safe automation patterns and scripts |
| [Security-Architecture](https://github.com/karimzaki/Security-Architecture) | Framework model, decisions and field lessons |

Karim Zaki, Microsoft security architect. These are my own views. Corrections are welcome: open an issue.
