# Assignment 4: Terraform Modules

## Objective
Structure Terraform configurations using reusable modules for better maintainability and scale.

## Steps Performed
1. Extracted the Docker container logic into a custom `nginx_container` module located in the root `modules/` directory.
2. Configured the module to accept `container_name`, `container_port`, and `image_name` as input variables.
3. Called the module twice from the root `main.tf` to successfully deploy two distinct Nginx containers running on ports 8081 and 8082.
