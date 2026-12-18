variable "docker_host" {
  description = "Docker engine endpoint (ssh:// in CI)."
  type        = string
}

variable "port" {
  description = "The one host port this space was given."
  type        = number
}

variable "bind_ip" {
  description = "Host address the front door binds to."
  type        = string
  default     = "127.0.0.1"

  validation {
    condition     = var.bind_ip == "127.0.0.1"
    error_message = "The front door binds to loopback only: Caddy is the only thing that faces the internet."
  }
}

variable "public_url" {
  description = "Public address of the space; empty on a local run."
  type        = string
  default     = ""
}

variable "envs" {
  description = "Environments the front door routes to. One entry = one route."
  type        = list(string)
  default     = ["integration", "prod"]
}

variable "edge_network" {
  description = "Name of the shared network the environment proxies join."
  type        = string
  default     = "catshop-edge"
}
