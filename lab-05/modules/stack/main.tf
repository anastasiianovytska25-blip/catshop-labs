terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.7"
    }
  }
}

locals {
  app_names = [for i in range(var.replicas) : "${var.env}-app-${i}"]

  digest = split("@", var.image)[1]

  db_name = "catshop"
  db_user = "catshop"
}

resource "docker_network" "env" {
  name = "${var.env}-net"
}

resource "docker_volume" "db" {
  name = "${var.env}-db-data"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_image" "app" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "db" {
  name    = "${var.env}-db"
  image   = docker_image.postgres.image_id
  restart = "unless-stopped"

  env = [
    "POSTGRES_USER=${local.db_user}",
    "POSTGRES_DB=${local.db_name}",
    "POSTGRES_PASSWORD=${var.db_password}",
  ]

  networks_advanced {
    name = docker_network.env.name
  }

  volumes {
    volume_name    = docker_volume.db.name
    container_path = "/var/lib/postgresql/data"
  }
}

resource "docker_container" "app" {
  count = var.replicas

  name     = local.app_names[count.index]
  hostname = local.app_names[count.index]
  image    = docker_image.app.image_id
  restart  = "unless-stopped"

  env = [
    "APP_ENV=${var.env}",
    "INSTANCE_ID=${local.app_names[count.index]}",
    "LOG_LEVEL=${var.log_level}",
    "CAT_GREETING=${var.cat_greeting}",
    "CATS_PER_PAGE=${var.cats_per_page}",
    "APP_SECRET=${var.app_secret}",
    "DATABASE_URL=postgresql://${local.db_user}:${urlencode(var.db_password)}@${docker_container.db.name}:5432/${local.db_name}",
    "IMAGE_DIGEST=${local.digest}",
  ]

  networks_advanced {
    name = docker_network.env.name
  }
}

locals {
  proxy_conf = templatefile("${path.module}/nginx.conf.tftpl", {
    app_names = docker_container.app[*].name
  })
}

resource "docker_container" "proxy" {
  name    = "${var.env}-proxy"
  image   = docker_image.nginx.image_id
  restart = "unless-stopped"

  networks_advanced {
    name = docker_network.env.name
  }

  networks_advanced {
    name = var.edge_network
  }

  upload {
    file    = "/etc/nginx/conf.d/default.conf"
    content = local.proxy_conf
  }
}
