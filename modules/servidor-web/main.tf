locals {
  tags_comuns = {
    Curso    = var.curso
    Ambiente = var.ambiente
  }

  nome_base = "atividade1-${var.ambiente}"
}

data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(local.tags_comuns, {
    Name = "${local.nome_base}-vpc"
  })
}

resource "aws_subnet" "publica" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.subnet_cidr
  map_public_ip_on_launch = true

  tags = merge(local.tags_comuns, {
    Name = "${local.nome_base}-subnet-publica"
  })
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id

  tags = merge(local.tags_comuns, {
    Name = "${local.nome_base}-igw"
  })
}

resource "aws_route_table" "publica" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }

  tags = merge(local.tags_comuns, {
    Name = "${local.nome_base}-rt-publica"
  })
}

resource "aws_route_table_association" "publica" {
  subnet_id      = aws_subnet.publica.id
  route_table_id = aws_route_table.publica.id
}

resource "aws_security_group" "web" {
  name        = "${local.nome_base}-sg"
  description = "Libera SSH restrito ao IP do aluno e HTTP publico."
  vpc_id      = aws_vpc.this.id

  ingress {
    description = "SSH restrito ao meu IP"
    from_port   = var.ssh_port
    to_port     = var.ssh_port
    protocol    = "tcp"
    cidr_blocks = [var.meu_ip_cidr]
  }

  ingress {
    description = "HTTP publico"
    from_port   = var.http_port
    to_port     = var.http_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Saida liberada"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.tags_comuns, {
    Name = "${local.nome_base}-sg"
  })
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.al2023.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.publica.id
  vpc_security_group_ids = [aws_security_group.web.id]

  user_data = <<-EOF
    #!/bin/bash
    dnf install -y httpd
    systemctl enable httpd
    systemctl start httpd
    cat <<HTML > /var/www/html/index.html
    <html>
    <body>
    <h1>Atividade 1 - Terraform</h1>
    <p>Aluno: ${var.aluno}</p>
    <p>Turma: ${var.turma}</p>
    <p>Ambiente: ${var.ambiente}</p>
    </body>
    </html>
    HTML
  EOF

  tags = merge(local.tags_comuns, {
    Name = "${local.nome_base}-ec2"
  })
}
