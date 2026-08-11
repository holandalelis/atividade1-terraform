# Atividade 1 - Infraestrutura Web na AWS com Terraform

Provisiona VPC + subnet publica, Internet Gateway, route table, Security Group
(SSH restrito ao meu IP, HTTP publico) e uma instancia EC2 (Amazon Linux 2023,
AMI dinamica) rodando httpd e servindo uma pagina com nome do aluno, turma e ambiente.
Usa modulo proprio (modules/servidor-web), state remoto em S3 e workspaces (dev/prod).

## Backend remoto (S3)

Bucket usado nesta entrega: **tf-state-pedrolelis-atividade1** (region us-east-1, use_lockfile = true).
O bucket foi criado antes do 'terraform init'.

## Como rodar do zero

1. Configure credenciais AWS (no Learner Lab: copie o bloco de AWS Details para ~/.aws/credentials).
2. Crie o bucket S3 (feito pelo script de setup) e confirme o nome no bloco backend do main.tf.
3. Preencha terraform.tfvars com meu_ip_cidr (/32), turma e curso.
4. terraform init
5. terraform workspace new dev  ; terraform apply
6. terraform workspace new prod ; terraform apply
7. Acesse a URL do output no navegador (mostra nome e turma).
8. terraform destroy em cada workspace ao final.

## Workspaces

dev -> t2.micro | prod -> t3.micro (variacao via terraform.workspace).

## Seguranca

SSH (22) liberado apenas para o meu IP (/32); HTTP (80) publico.
Nenhuma credencial versionada. terraform.tfvars (com o IP) esta no .gitignore.

## Tags

Name, Curso e Ambiente (= terraform.workspace) em todos os recursos.
