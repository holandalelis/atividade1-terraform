variable "aws_region" {
  description = "Regiao AWS onde a infraestrutura sera criada."
  type        = string
  default     = "us-east-1"
}

variable "curso" {
  description = "Nome do curso (tag Curso em todos os recursos)."
  type        = string
  default     = "Pos-graduacao - Infraestrutura como Codigo"
}

variable "aluno" {
  description = "Nome do aluno exibido na pagina web."
  type        = string
  default     = "Pedro Lelis"
}

variable "turma" {
  description = "Identificacao da turma exibida na pagina web."
  type        = string
  default     = "PREENCHER-TURMA"
}

variable "meu_ip_cidr" {
  description = "Seu IP publico em CIDR /32 (libera SSH so para voce)."
  type        = string
}

variable "http_port" {
  description = "Porta HTTP liberada publicamente."
  type        = number
  default     = 80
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
