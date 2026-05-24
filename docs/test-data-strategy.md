# Estrategia de Dados de Teste e LGPD

## Principios

O projeto utiliza apenas dados ficticios e nao sensiveis. A estrategia segue principios de minimizacao, finalidade, rastreabilidade e descarte seguro, alinhados a uma abordagem compativel com LGPD em contexto de QA.

## Diretrizes

- Nao utilizar dados reais de clientes.
- Nao versionar credenciais, documentos oficiais ou informacoes financeiras reais.
- Usar dados sinteticos ou mascarados para jornadas funcionais.
- Evitar logs com informacoes sensiveis.
- Separar dados por ambiente quando aplicavel.

## Massa Atual

| Arquivo | Uso | Observacao |
| --- | --- | --- |
| `test-data/users.json` | Login, cadastro e pagamento simulado | Dados ficticios e e-mails `example.com` |

## Dados de Pagamento

O numero de cartao usado e ficticio e serve apenas para preencher formulario em ambiente de pratica. Em sistemas reais, dados PCI devem ser tratados com tokenizacao, cofres de segredo e ambientes homologados.

## Boas Praticas para Ambiente Bancario

- Usar geradores de dados sinteticos homologados.
- Mascarar CPF, conta, agencia, telefone e e-mail em logs.
- Restringir acesso a massas por papel e necessidade.
- Renovar dados periodicamente.
- Garantir descarte apos ciclos de teste.
- Documentar origem, finalidade e validade da massa.

## Controles Recomendados

- Variaveis de ambiente para segredos.
- Arquivos `.env` fora do Git.
- Repositorios privados para projetos reais.
- Auditoria de acesso a ambientes.
- Revisao periodica de dados versionados.
