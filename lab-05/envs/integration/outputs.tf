output "url" {
  description = "Where integration answers from the outside."
  value       = var.public_url != "" ? "${trimsuffix(var.public_url, "/")}/integration/" : ""
}

output "digest" {
  description = "The digest integration runs."
  value       = module.stack.digest
}

output "app_containers" {
  value = module.stack.app_containers
}

output "proxy_config" {
  value = module.stack.proxy_config
}
