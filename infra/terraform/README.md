# Terraform Baseline

This folder is Step 2 baseline for the existing GrabPic EC2 stack.

## What this step does
- Configures Terraform AWS provider and remote state backend.
- Reads current infrastructure (existing EC2 + default VPC/subnets).
- Produces outputs for planning Step 3 import/manage actions.

## Commands

```bash
cd infra/terraform
terraform init
terraform plan
terraform apply
```

## Notes
- This step is read-only. No new resources are defined here.
- Next step will add managed resources and import existing infrastructure into state.
