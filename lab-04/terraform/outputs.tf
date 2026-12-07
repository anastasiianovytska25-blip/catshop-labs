# Public address; the grader sends /health and /whoami here.
output "url" {
  description = "Where the stack answers from the outside."
  value       = var.public_url != "" ? trimsuffix(var.public_url, "/") : "http://${var.bind_ip}:${var.port}"
}

# Rendered proxy config, printed after apply (for the pull request).
output "proxy_config" {
  description = "The proxy's nginx configuration as Terraform rendered it."
  value       = local.proxy_conf
}
