output "public_ip" {
  description = "IP publico da instancia EC2 criada."
  value       = module.servidor_web.public_ip
}

output "public_dns" {
  description = "DNS publico da instancia EC2 criada."
  value       = module.servidor_web.public_dns
}

output "url_http" {
  description = "URL para acessar a pagina web no navegador."
  value       = "http://${module.servidor_web.public_ip}"
}

output "ambiente" {
  description = "Workspace/ambiente atual em que a infra foi provisionada."
  value       = terraform.workspace
}

output "instance_type" {
  description = "Tipo de instancia usado neste ambiente."
  value       = local.instance_type
}
