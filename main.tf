terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "tf-state-pedrolelis-atividade1"
    key          = "atividade1/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  instance_type_por_ambiente = {
    dev  = "t2.micro"
    prod = "t3.micro"
  }

  ambiente      = terraform.workspace
  instance_type = lookup(local.instance_type_por_ambiente, terraform.workspace, "t2.micro")
}

module "servidor_web" {
  source = "./modules/servidor-web"

  ambiente      = local.ambiente
  curso         = var.curso
  aluno         = var.aluno
  turma         = var.turma
  meu_ip_cidr   = var.meu_ip_cidr
  instance_type = local.instance_type
  http_port     = var.http_port
  vpc_cidr      = var.vpc_cidr
  subnet_cidr   = var.subnet_cidr
}
