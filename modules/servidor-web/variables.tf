variable "ambiente" {
  description = "Nome do ambiente/workspace atual (ex.: dev, prod). Usado em nomes e tags."
  type        = string
}

variable "curso" {
  description = "Nome do curso, usado na tag Curso de todos os recursos."
  type        = string
}

variable "vpc_cidr" {
  description = "Bloco CIDR da VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "Bloco CIDR da subnet publica."
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "Tipo da instancia EC2 (varia por ambiente via terraform.workspace)."
  type        = string
  default     = "t2.micro"
}

variable "http_port" {
  description = "Porta HTTP liberada no Security Group para 0.0.0.0/0."
  type        = number
  default     = 80
}

variable "ssh_port" {
  description = "Porta SSH liberada no Security Group, restrita ao IP do aluno."
  type        = number
  default     = 22
}

variable "meu_ip_cidr" {
  description = "Seu IP publico em formato CIDR /32. Libera SSH apenas para voce."
  type        = string
}

variable "aluno" {
  description = "Nome do aluno exibido na pagina web."
  type        = string
}

variable "turma" {
  description = "Identificacao da turma exibida na pagina web."
  type        = string
}
