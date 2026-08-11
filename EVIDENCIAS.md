# Evidências — Atividade 1 (Terraform)

**Aluno:** Pedro Lélis
**Turma:** ALLv2PT-BR-LTI13-181138
**Curso:** Pós-graduação — Infraestrutura como Código
**Ambiente:** AWS Academy Learner Lab (conta 573006426149, us-east-1, identidade `assumed-role/voclabs`)

## Bucket S3 (backend remoto)

`tf-state-pedrolelis-atividade1` — region us-east-1, `use_lockfile = true`, versionamento habilitado.
Criado antes do `terraform init`; `init/apply` rodaram de fato contra esse backend.

## Workspaces

`dev` (t2.micro) e `prod` (t3.micro) — mesmo código, tipo de instância variando via `terraform.workspace`.

---

## 1. `terraform apply` — workspace DEV

`Apply complete! Resources: 7 added` · `ambiente = "dev"` · `instance_type = "t2.micro"` · IP `54.204.64.214`

![Apply dev](evidencias/01-apply-dev.png)

## 2. Página web no navegador (DEV)

Acessada em `http://54.204.64.214`, exibindo nome do aluno, turma e ambiente.

![Pagina web](evidencias/02-pagina-web-dev.png)

## 3. `terraform apply` — workspace PROD

`Apply complete! Resources: 7 added` · `ambiente = "prod"` · `instance_type = "t3.micro"` · IP `98.86.255.5`

![Apply prod](evidencias/03-apply-prod.png)

## 4. `terraform destroy` — workspace PROD

`Destroy complete! Resources: 7 destroyed.`

![Destroy prod](evidencias/04-destroy-prod.png)

## 5. `terraform destroy` — workspace DEV

`Destroy complete! Resources: 7 destroyed.`

![Destroy dev](evidencias/05-destroy-dev.png)

---

## Qualidade e segurança

- `terraform fmt -check` sem apontamentos; `terraform validate` → Success!
- Security Group: SSH (22) apenas para o IP do aluno `187.111.90.6/32`; HTTP (80) público.
- Nenhuma credencial versionada; `terraform.tfvars` no `.gitignore`; credenciais do lab apenas em `~/.aws/credentials`.
- Tags `Name`, `Curso`, `Ambiente` (= `terraform.workspace`) em todos os recursos.
