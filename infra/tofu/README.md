# AWS IoT Core IaC

This directory contains an OpenTofu/Terraform starter for AWS IoT Core in `eu-central-1`.

## What it manages

- AWS IoT data endpoint lookup
- publisher and subscriber IoT policies
- optional custom domain configuration placeholders
- optional topic rule placeholder

## What it does not manage by default

- actual client private keys
- full fleet provisioning flow
- custom authorizer Lambda

Those can be added later.

## Typical usage

```bash
cp terraform.tfvars.example terraform.tfvars
tofu init
tofu plan
tofu apply
```
