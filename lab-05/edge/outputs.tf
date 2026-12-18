output "url" {
  description = "Where the front door answers from the outside."
  value       = var.public_url != "" ? trimsuffix(var.public_url, "/") : "http://${var.bind_ip}:${var.port}"
}

output "network" {
  description = "The shared network every environment proxy joins."
  value       = docker_network.edge.name
}

output "edge_config" {
  description = "The front door's nginx configuration as Terraform rendered it."
  value       = local.edge_conf
}
