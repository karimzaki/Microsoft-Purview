# Endpoint DLP

> Control what happens to sensitive files on the computer itself.

## In plain words

Normal DLP protects mail and cloud files. Endpoint DLP protects the computer itself: copying to a USB drive, printing, or uploading to a private website. This guide gives a starting table of what to allow, warn or block, and a simple test.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| DLP | Data loss prevention: rules that stop sensitive data from leaving |

</details>

## Prerequisites

Supported Windows or macOS devices, onboarded to Purview. Devices already onboarded to Defender for Endpoint appear in the list. Servers need Endpoint DLP turned on separately.

## Starting action matrix

| Activity | Confidential | Highly Confidential | Reason |
|---|---|---|---|
| Upload to unapproved cloud | Block with override | Block | Most common exit |
| Unallowed browser | Block | Block | Moves work to a browser DLP can inspect |
| Copy to USB | Block with override | Block | Easy to lose |
| Copy to network share | Audit | Block with override | Many valid uses |
| Print | Audit | Block with override | Includes PDF printers |
| Clipboard | Audit | Audit | Blocking breaks daily work |
| RDP and Bluetooth | Audit | Block | Rare valid use |

Begin with **Audit** in every cell for two weeks. The table is the destination, not the first day.

## Two gaps to close

1. **Files that could not be scanned.** Add a rule with *Document could not be scanned*, then block with override for USB and network share. Otherwise a protected archive walks out.
2. **Conversion before exit.** Rules must use content as well as labels. See the [label-loss gap](../docs/label-loss-gap.md).

## Test script for the pilot

| Test file | Action | Expected |
|---|---|---|
| Sample card numbers in Word | Copy to USB | Event in Activity explorer within the expected delay |
| Same file saved as CSV | Upload to personal cloud | Same rule matches |
| Password-protected archive | Copy to USB | Unscanned rule matches |
| Clean file | All actions | No match |

Use Microsoft test values, never real card numbers.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:03 and SE:08 |
| Cloud Adoption Framework | Secure and Manage |
| Zero Trust | Assume breach |
| Microsoft cloud security benchmark | Data Protection (DP), Endpoint Security (ES) |
| ISO/IEC 27001:2022 Annex A | A.7.10, A.8.12 |

## References

- [Endpoint DLP overview](https://learn.microsoft.com/purview/endpoint-dlp-learn-about)
- [Files that fail to scan](https://learn.microsoft.com/purview/dlp-create-policy-edlp-scan-fails)
- [Endpoint settings](https://learn.microsoft.com/purview/dlp-configure-endpoint-settings)

[Repository home](../README.md)
