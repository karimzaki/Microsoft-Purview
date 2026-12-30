# Microsoft Purview

Private Microsoft security engineering knowledge repository for reusable, sanitized resources.

## Repository structure

| Directory | Purpose |
|---|---|
| [dlp/](dlp/) | Data loss prevention policy designs and test matrices |
| [sensitivity-labels/](sensitivity-labels/) | Classification and protection designs |
| [endpoint-dlp/](endpoint-dlp/) | Endpoint DLP pilot, exceptions and validation |
| [docs/](docs/) | Rollout plans and operational procedures |

## Contribution and security standards

- Never commit credentials, secrets, personal data, customer names or live tenant identifiers.
- Use sanitized samples and document prerequisites, permissions, supported versions and expected results.
- Test changes in a non-production environment; document validation, exceptions and rollback where applicable.
- Review changes and verify product guidance against [Microsoft Learn](https://learn.microsoft.com/purview/).
- Treat examples as draft until tested and approved for deployment.
