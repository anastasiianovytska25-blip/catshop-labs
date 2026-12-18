terraform {
  required_version = "~> 1.9"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.7"
    }
  }
}

provider "docker" {
  host = var.docker_host

  registry_auth {
    address  = "ghcr.io"
    username = var.registry_user
    password = var.registry_token
  }
}

module "stack" {
  source = "../../modules/stack"

  env           = "integration"
  image         = var.image
  log_level     = "debug"
  cats_per_page = 5
  cat_greeting  = var.cat_greeting
  db_password   = var.db_password
  app_secret    = var.app_secret
}
