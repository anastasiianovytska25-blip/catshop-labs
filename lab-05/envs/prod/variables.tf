variable "docker_host" {
  description = "Docker engine endpoint (ssh:// in CI), from catshop-cert."
  type        = string
}

variable "public_url" {
  description = "Public address of the space, from catshop-cert; empty on a local run."
  type        = string
  default     = ""
}

variable "image" {
  description = "The image by digest, from the resolve job."
  type        = string
}

variable "cat_greeting" {
  description = "Environment VARIABLE CAT_GREETING."
  type        = string
}

variable "db_password" {
  description = "Environment SECRET DB_PASSWORD."
  type        = string
  sensitive   = true
}

variable "app_secret" {
  description = "Environment SECRET APP_SECRET."
  type        = string
  sensitive   = true
}

variable "registry_user" {
  description = "Who pulls from GHCR (github.actor)."
  type        = string
}

variable "registry_token" {
  description = "This run's GITHUB_TOKEN, used only to pull the image."
  type        = string
  sensitive   = true
}
