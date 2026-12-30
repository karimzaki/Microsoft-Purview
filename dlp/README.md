# DLP pilot to production

> A DLP policy that blocks on day one protects nothing by day ten, because someone turned it off.

## Scope a pilot you can finish

| Item | Pilot choice |
|---|---|
| Devices | Up to ten enrolled Windows 11 devices |
| Data | Two sensitive types that matter to the business |
| Locations | Exchange, SharePoint, OneDrive, Teams, then devices |
| Out of scope | Servers, macOS and personal devices, stated in writing |
| Duration | Three months, with one review each month |

## Rules to start with

| Rule | Condition | Simulation | Later |
|---|---|---|---|
| Payment cards | Credit card number, medium confidence, one or more | Audit | Block external sharing with override |
| Bulk payment cards | Ten or more | Audit and alert | Block |
| Credentials | General password and secret patterns | Audit | Block external sharing |
| Top label leaves | Highly Confidential label and external recipient | Audit and alert | Block |

## The logic mistake that floods the queue

A rule used **OR** between *file is larger than X* and *content is sensitive*. It matched every large file. The business saw noise and lost trust.

| Written as | Meaning |
|---|---|
| Size OR sensitive | All large files, plus all sensitive files |
| Size **AND** sensitive | Large sensitive files, which was the intent |

Read each rule aloud before saving it. Then test one file that must match and one that must not.

## Stages and gates

| Stage | Mode | Gate |
|---|---|---|
| 1 | Simulation, no tips | False positives under an agreed limit |
| 2 | Simulation with policy tips | Users understand the message |
| 3 | Block with override | Override reasons reviewed weekly |
| 4 | Block | Data owner signs off |

[New-DlpPilotPolicy.ps1](New-DlpPilotPolicy.ps1) creates stage 1 for payment cards. It shows a plan until you add `-Apply`.

## Measures that matter

Matches per 100 users, override rate, false positive rate, repeat users after coaching, and time from alert to owner decision.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:03 and SE:10; Operational Excellence |
| Cloud Adoption Framework | Govern and Secure |
| Zero Trust | Assume breach; least privilege |
| Microsoft cloud security benchmark | Data Protection (DP) |
| ISO/IEC 27001:2022 Annex A | A.5.14, A.8.12 |

## References

- [Plan for DLP](https://learn.microsoft.com/purview/dlp-overview-plan-for-dlp)
- [Deploy DLP policies](https://learn.microsoft.com/purview/dlp-create-deploy-policy)
- [DLP policy reference](https://learn.microsoft.com/purview/dlp-policy-reference)

[Repository home](../README.md)
