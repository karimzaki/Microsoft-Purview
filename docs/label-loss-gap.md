# How a confidential file loses its protection

> A user opens a confidential Excel file and saves it as CSV. The new file has the same data, but no label and no protection. This page shows how to close that gap.

## In plain words

In Microsoft 365 you can put a **label** on a file, for example *Confidential*. The label is stored inside the file. It can also encrypt the file.

Some file types cannot store a label. If a user saves the file in one of those types, the new copy contains the data but not the label. This is usually not an attack. People do it to send data to another program or to make a file smaller.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| DLP | Data loss prevention: rules that stop sensitive data from leaving |

</details>

<img src="../visuals/03-label-loss.png" alt="How Save As removes the protection" width="560">

## What happens, step by step

1. A user opens `Salaries.xlsx`. It has the label *Confidential* and is encrypted.
2. The user selects **Save As** and chooses CSV.
3. Excel creates `Salaries.csv`. It has all the numbers. It has no label and no encryption.
4. The user sends the CSV by email.
5. The security rule says: *block files with the label Confidential*. The CSV has no label, so the rule does nothing.

## Which actions remove the label?

| Action | Is the label on the new file? |
|---|---|
| Save as CSV or TXT | No. These formats cannot store it. |
| Print to a PDF printer | No. It creates a completely new file. |
| Export to PDF from a supported Office app | It can be kept |
| Save as RTF or another old format | Test it with your Office version |
| Copy the text into another program | No |

Try this yourself with a test file. It takes ten minutes, and the result can differ between Office versions.

## How to close the gap

Do not depend on the label alone. Use several checks, so that if one misses the file, another one finds it.

| # | What to do | Why it helps |
|---|---|---|
| 1 | Add a **content** check to the DLP rule, for example "contains credit card numbers" | The data is still in the CSV, so the rule finds it |
| 2 | Write the rule as: label is Confidential **or** the content is sensitive | One of the two is enough to stop the file |
| 3 | Use Endpoint DLP for USB, printing and web upload | It works on the computer, where the copy is made |
| 4 | For the highest label, remove the right to export and copy | The user cannot create the unprotected copy |
| 5 | Review who removes or lowers labels | It shows habits that need training, and sometimes bad intent |

These two queries help with number 5: [label-removed-or-changed](hunting/label-removed-or-changed.kql) and [plain-copy-after-labeled-file](hunting/plain-copy-after-labeled-file.kql).

## How to test

1. Create a test file with the label *Confidential* and Microsoft sample card numbers.
2. Save it as CSV.
3. Try to send the CSV to an external test address.
4. The rule should find it. If it does not, the rule checks only the label.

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
