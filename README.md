# Microsoft Purview: protect the content, not only the label

> Know which files are sensitive, and stop them from leaving the company.

Microsoft Purview can mark a file as confidential and can stop it from being shared. Both features have limits. For example, a label can disappear when somebody saves the file in another format. This repository explains how to use labels and data loss rules together, so that one covers the weakness of the other.

## Start here

1. Agree the [four labels](sensitivity-labels/README.md).
2. Run DLP in [simulation](dlp/README.md) and tune.
3. Close the [label-loss gap](docs/label-loss-gap.md).
4. Extend to devices with [Endpoint DLP](endpoint-dlp/README.md).

## What is inside

| Area | What you get |
|---|---|
| [Sensitivity labels](sensitivity-labels/README.md) | Four levels and what each one does |
| [Block personal devices from secret content](sensitivity-labels/block-byod-on-top-label.md) | Authentication context design |
| [DLP](dlp/README.md) | Pilot plan, rule logic, simulation script |
| [Label-loss gap](docs/label-loss-gap.md) | What happens on Save As, and how to catch it |
| [Endpoint DLP](endpoint-dlp/README.md) | USB, print, share, browser and unscanned files |
| [Hunting KQL](docs/hunting/README.md) | Three queries for label and data movement |

## How the content is built

1. **Problem first.** Each guide starts from a situation met in real delivery work, with every identifying detail removed.
2. **Decision, then configuration.** The reason for a control comes before the setting.
3. **Safe rollout.** Report-only or audit mode, a pilot, a success test and a way back.
4. **Framework check.** Designs are reviewed against the Well-Architected Framework (WAF), Cloud Adoption Framework (CAF), Zero Trust and the Microsoft cloud security benchmark. The method is in [Security-Architecture](https://github.com/karimzaki/Security-Architecture).

**Validation status (December 2026):** KQL passes the Kusto parser against columns published on Microsoft Learn, and PowerShell passes the PowerShell 7 parser. Nothing here has been run against your tenant. Test it before production.

**Privacy:** no customer names, users, devices, addresses, tenant IDs or evidence. Values in `<ANGLE_BRACKETS>` are placeholders.

## Related repositories

| Repository | Focus |
|---|---|
| [isoc](https://github.com/karimzaki/isoc) | SOC runbooks, hunting and anonymized cases |
| [Microsoft-Entra-ID](https://github.com/karimzaki/Microsoft-Entra-ID) | Identity, Conditional Access and privileged roles |
| [Microsoft-Intune](https://github.com/karimzaki/Microsoft-Intune) | Device hardening, remediations and BYOD |
| [Active-Directory](https://github.com/karimzaki/Active-Directory) | AD hardening and domain controller modernization |
| [Microsoft-Sentinel](https://github.com/karimzaki/Microsoft-Sentinel) | Analytics rules, cost and coverage |
| [Microsoft-Defender-XDR](https://github.com/karimzaki/Microsoft-Defender-XDR) | Exposure, custom detections and XDR operations |
| [exchangeonline](https://github.com/karimzaki/exchangeonline) | Mail security and migrations |
| [Security-Automation](https://github.com/karimzaki/Security-Automation) | Safe automation patterns and scripts |
| [Security-Architecture](https://github.com/karimzaki/Security-Architecture) | Framework model, decisions and field lessons |

## Author

**Karim Zaki**, Microsoft security architect. I design and run Microsoft security for hybrid environments. These are my working notes, written so another engineer can use them.

Views are my own. Microsoft product names belong to Microsoft.
