# datalab-infra

Laboratório de infraestrutura de dados no Azure com Terraform e GitHub Actions.
Usa somente dados fictícios.

## Estrutura

| Pasta | Conteúdo |
|---|---|
| `bootstrap/` | Storage do state remoto (executado uma vez, com state local) |
| `modules/` | Módulos reutilizáveis |
| `environments/dev/` | Ambiente de desenvolvimento |
| `.github/workflows/` | Validação automática nos pull requests |

## Padrão de nomes

`<tipo>-<workload>-<ambiente>-<região>-<instância>`, por exemplo `rg-datalab-dev-brs-001`.
Storage Accounts não aceitam hífen: `stdatalabdevbrs001`.

## Fluxo de mudança

1. Crie uma branch curta a partir da `main`.
2. Abra um pull request.
3. Aguarde o check `validate` passar e revise o diff.
4. Faça o merge.

## Validar localmente

```bash
terraform fmt -check -recursive
cd environments/dev
terraform init -backend=false
terraform validate
```

## Regras

- Nunca versione segredos, arquivos de state ou IDs de assinatura.
- Versione os arquivos `.terraform.lock.hcl`.
