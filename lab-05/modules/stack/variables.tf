variable "env" {
  description = "Environment name. Becomes the prefix of every container, network and volume."
  type        = string
}

variable "image" {
  description = "The application image, pinned by digest: ghcr.io/<owner>/<repo>/catshop@sha256:<64 hex>."
  type        = string

  validation {
    condition     = can(regex("@sha256:[0-9a-f]{64}$", var.image))
    error_message = "The image must be pinned by digest (name@sha256:...). A tag is a pointer somebody can move."
  }
}

variable "replicas" {
  description = "How many copies of the application."
  type        = number
  default     = 2

  validation {
    condition     = var.replicas >= 1 && var.replicas <= 9
    error_message = "Between 1 and 9 copies."
  }
}

variable "edge_network" {
  description = "The shared network created by the edge root."
  type        = string
  default     = "catshop-edge"
}

variable "log_level" {
  type    = string
  default = "info"
}

variable "cat_greeting" {
  type = string
}

variable "cats_per_page" {
  type    = number
  default = 3
}

variable "db_password" {
  type      = string
  sensitive = true

  validation {
    condition     = length(var.db_password) >= 12
    error_message = "DB_PASSWORD is missing or shorter than 12 characters. Is the environment secret set?"
  }
}

variable "app_secret" {
  type      = string
  sensitive = true

  validation {
    condition     = length(var.app_secret) >= 12
    error_message = "APP_SECRET is missing or shorter than 12 characters. Is the environment secret set?"
  }
}
