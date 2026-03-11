# Assignment 5 & Bonus: Automation and Dynamic Infrastructure

## Objective
Automate Terraform validation using CI workflows and dynamically generate infrastructure using expressions.

## Steps Performed
1. **CI Automation (Assignment 5):** Created a GitHub Actions workflow (`.github/workflows/terraform-check.yml`) to automatically run `terraform fmt`, `terraform validate`, and `terraform plan` on repository pushes.
2. **Dynamic Generation (Bonus):** Utilized the `for_each` meta-argument to dynamically provision multiple Nginx containers based on a structured list of objects (`container_config`).
3. **Advanced Outputs:** Leveraged a `for` expression to iterate through the deployed modules and output a clean array of all generated container URLs.This folder corresponds to Assignment 5, which focuses on the GitHub Actions workflow located in .github/workflows.
