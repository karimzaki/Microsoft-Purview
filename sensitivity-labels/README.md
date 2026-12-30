# Four labels people can remember

> Four clear labels, and what each one does to a file.

## In plain words

A sensitivity label is a tag on a file, such as *Confidential*. The tag can also protect the file, for example by encrypting it. If there are too many labels, people choose one at random. This guide uses four labels, explains what each one does, and shows how to introduce them.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| DLP | Data loss prevention: rules that stop sensitive data from leaving |

</details>

| Label | Plain meaning | Protection | Sharing |
|---|---|---|---|
| Public | Approved for anyone | None | Open |
| Internal | Default for daily work | Marking optional | Inside the organization |
| Confidential | Harm if it leaks | Encryption, employees can edit | Named external people, with DLP check |
| Highly Confidential | Serious harm if it leaks | Encryption, named groups, no copy or print where needed | Blocked by default |

## Design decisions

1. **Default to Internal.** Users then act only on exceptions.
2. **Ask for a reason on downgrade.** The text is useful evidence.
3. **Keep encryption for the top two levels.** Encrypting everything breaks search, automation and partners.
4. **Separate file labels from container labels.** A label on a site controls the site. It does not label the files inside.
5. **Publish to a pilot first.** Renaming is easy on day one and painful in year two.

## Rollout

| Phase | Outcome |
|---|---|
| Discover | Top ten sensitive data types and their owners |
| Pilot | One team per business unit uses all four labels |
| Recommend | Auto-labeling suggests; users decide |
| Enforce | Mandatory labeling, then DLP conditions |
| Operate | Monthly review of downgrades and false suggestions |

For file shares on servers, add the information protection scanner in discovery mode before any enforcement.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:03 and SE:07 |
| Cloud Adoption Framework | Govern and Secure |
| Zero Trust | Least privilege; verify explicitly |
| Microsoft cloud security benchmark | Data Protection (DP) |
| ISO/IEC 27001:2022 Annex A | A.5.12, A.5.13, A.8.24 |

## References

- [Sensitivity labels](https://learn.microsoft.com/purview/sensitivity-labels)
- [Labels for containers](https://learn.microsoft.com/purview/sensitivity-labels-teams-groups-sites)

[Repository home](../README.md)
