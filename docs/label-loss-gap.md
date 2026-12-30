# The label-loss gap

> The most common bypass is not an attack. It is Save As.

## The case

A labeled spreadsheet was exported to a plain format. The copy had the same data, no label and no encryption. Every rule that asked *"is it labeled Confidential?"* answered no.

## What removes the label

| Action | Label on the copy | Encryption on the copy |
|---|---|---|
| Save as CSV or TXT | Lost; the format cannot hold it | Lost |
| Save as RTF or old formats | Test in your build | Test in your build |
| Print to a PDF printer | Lost; it is a new file | Lost |
| Export to PDF from a supported Office app | Can be kept | Can be kept |
| Copy text to another app | Not applicable | Lost |

Test this with your own Office version and printer drivers. Results differ, and the test takes ten minutes.

## Defense in layers

| Layer | Control | Why |
|---|---|---|
| 1 | DLP conditions on **content**: sensitive information types, trainable classifiers, document fingerprints | Survives label loss |
| 2 | Label condition **OR** content condition in the same rule | Either one is enough |
| 3 | Endpoint DLP on create, print, USB and upload | Acts where conversion happens |
| 4 | Usage rights without *Export* or *Copy* for the top label | Prevents the conversion |
| 5 | Monitor removal and downgrade | Finds habits and intent |

Use [label-removed-or-changed](hunting/label-removed-or-changed.kql) and [plain-copy-after-labeled-file](hunting/plain-copy-after-labeled-file.kql).

## Decision

Never use the label as the **only** condition for data that would hurt the business. Use the label to express intent and content inspection to verify it.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:03 and SE:10 |
| Cloud Adoption Framework | Secure and Govern |
| Zero Trust | Assume breach |
| Microsoft cloud security benchmark | Data Protection (DP) |
| ISO/IEC 27001:2022 Annex A | A.5.13, A.8.12 |

## References

- [DLP policy reference](https://learn.microsoft.com/purview/dlp-policy-reference)
- [Label activities](https://learn.microsoft.com/purview/data-classification-activity-explorer-available-events)
- [Endpoint DLP](https://learn.microsoft.com/purview/endpoint-dlp-learn-about)

[Repository home](../README.md)
