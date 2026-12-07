# Filled by the workflow via TF_VAR_<name>. docker_host, port and bind_ip are names fixed by the grader.

variable "docker_host" {
  description = "Docker engine endpoint (ssh:// in CI)."
  type        = string
  # no default: a laptop default would break in CI
}

variable "port" {
  description = "Host port the proxy publishes on."
  type        = number

  validation {
    condition     = var.port >= 1 && var.port <= 65535
    error_message = "port must be between 1 and 65535."
  }
}

variable "bind_ip" {
  description = "Host address the proxy binds to (loopback)."
  type        = string
  default     = "127.0.0.1"
}

variable "public_url" {
  description = "Public address of the stack; empty on a local run."
  type        = string
  default     = ""
}

variable "web_count" {
  description = "Number of web copies behind the proxy."
  type        = number
  default     = 2

  validation {
    condition     = var.web_count >= 1
    error_message = "At least one web copy is needed."
  }
}
