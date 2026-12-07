# Pinned versions: Terraform 1.x from 1.9, docker provider 4.x, random provider 3.x.
terraform {
  required_version = "~> 1.9"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.7"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.9"
    }
  }
}

# Which Docker engine to manage: the course server in CI.
provider "docker" {
  host = var.docker_host
}

# One network: containers find each other by name.
resource "docker_network" "net" {
  name = "catshop-net"
}

# Database files live here, outside the container.
resource "docker_volume" "db_data" {
  name = "catshop-db-data"
}

# Generated password, never typed (it still lands in the state).
resource "random_password" "db" {
  length  = 24
  special = false
}

# Public images; keep_locally = destroy does not delete them from the server.
resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

# Database: no ports block, reachable only on the network as catshop-db:5432.
resource "docker_container" "db" {
  name    = "catshop-db"
  image   = docker_image.postgres.image_id
  restart = "unless-stopped"

  env = [
    "POSTGRES_USER=catshop",
    "POSTGRES_DB=catshop",
    "POSTGRES_PASSWORD=${random_password.db.result}",
  ]

  networks_advanced {
    name = docker_network.net.name
  }

  volumes {
    volume_name    = docker_volume.db_data.name
    container_path = "/var/lib/postgresql/data"
  }
}

# Web copies: one resource, web_count containers, no ports.
resource "docker_container" "web" {
  count = var.web_count

  name     = "catshop-web-${count.index}"
  hostname = "web-${count.index}" # what /whoami prints
  image    = docker_image.nginx.image_id
  restart  = "unless-stopped"

  networks_advanced {
    name = docker_network.net.name
  }

  upload {
    file    = "/etc/nginx/conf.d/default.conf"
    content = file("${path.module}/web.conf")
  }
}

# Proxy config rendered from the web names; this reference makes the proxy wait for the web copies.
locals {
  proxy_conf = templatefile("${path.module}/nginx.conf.tftpl", {
    web_names = docker_container.web[*].name
  })
}

# Proxy: the only container with ports, bound to var.bind_ip.
resource "docker_container" "proxy" {
  name    = "catshop-proxy"
  image   = docker_image.nginx.image_id
  restart = "unless-stopped"

  networks_advanced {
    name = docker_network.net.name
  }

  ports {
    internal = 80
    external = var.port
    ip       = var.bind_ip
  }

  upload {
    file    = "/etc/nginx/conf.d/default.conf"
    content = local.proxy_conf
  }
}
