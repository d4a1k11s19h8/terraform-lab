# Assignment 2: Variables and Multiple Configurations

## Objective
Learn how to parameterize Terraform configurations to manage different environments using variable definitions.

## Steps Performed
1. Extracted hardcoded values into `filename` and `message` input variables.
2. Created environment-specific variable files: `dev.tfvars` and `prod.tfvars`.
3. Tested dynamic deployment by passing specific variable files via the CLI using `terraform apply -var-file="<environment>.tfvars"`.
