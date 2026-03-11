# Assignment 3: Managing Containers with Terraform

## Objective
Use Terraform to provision and manage Docker containers locally.

## Steps Performed
1. Configured the `kreuzwerker/docker` provider to interface with the local Docker daemon.
2. Pulled the `nginx:latest` image directly via Terraform.
3. Provisioned a Docker container, mapping internal port 80 to external host port 8080.
4. Configured an output variable to display the accessible service URL (`http://localhost:8080`).
