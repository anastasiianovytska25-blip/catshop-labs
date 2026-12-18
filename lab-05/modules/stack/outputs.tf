output "app_containers" {
  description = "Names of the application copies."
  value       = docker_container.app[*].name
}

output "proxy" {
  description = "The name the front door routes to."
  value       = docker_container.proxy.name
}

output "digest" {
  description = "The digest this environment runs."
  value       = local.digest
}

output "proxy_config" {
  description = "The environment proxy's nginx configuration as Terraform rendered it."
  value       = local.proxy_conf
}
