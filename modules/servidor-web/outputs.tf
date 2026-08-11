output "public_ip" {
  description = "IP publico da instancia EC2."
  value       = aws_instance.web.public_ip
}

output "public_dns" {
  description = "DNS publico da instancia EC2."
  value       = aws_instance.web.public_dns
}

output "instance_id" {
  description = "ID da instancia EC2 criada."
  value       = aws_instance.web.id
}

output "ami_id" {
  description = "ID da AMI Amazon Linux 2023 resolvida dinamicamente."
  value       = data.aws_ami.al2023.id
}
