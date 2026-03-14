# Certificate strategy

Recommended approach:

- Use mTLS for trusted long-lived clients.
- Attach the `publisher` policy to producer certificates.
- Attach the `subscriber` policy to the Telegraf certificate.

This starter intentionally does not create real device private keys in Terraform state.

## Suggested operational model

- Create/import certificates outside Terraform.
- Attach policies with AWS CLI or an expanded Terraform module later.
- Keep private keys out of Git and out of Terraform state.

## Example attachment commands

```bash
aws iot attach-policy --policy-name tipcs-prod-publisher --target <CERT_ARN>
aws iot attach-policy --policy-name tipcs-prod-subscriber --target <CERT_ARN>
```
