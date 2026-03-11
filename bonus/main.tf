terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

variable "container_config" {
  type = list(object({
    name = string
    port = number
  }))
  default = [
    { name = "web1", port = 8081 },
    { name = "web2", port = 8082 },
    { name = "web3", port = 8083 }
  ]
}

# The for_each loop iterates over the config list
module "dynamic_nginx" {
  source   = "../modules/nginx_container"
  for_each = { for c in var.container_config : c.name => c }

  container_name = each.value.name
  container_port = each.value.port
  image_name     = "nginx:latest"
}

# Outputs a formatted list of strings matching the assignment specification
output "container_urls" {
  value = [for instance in module.dynamic_nginx : instance.url]
}
