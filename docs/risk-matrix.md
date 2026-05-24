# Matriz de Risco

| Jornada | Risco | Impacto | Probabilidade | Prioridade | Cobertura |
| --- | --- | --- | --- | --- | --- |
| Login valido | Cliente impedido de acessar conta | Alto | Media | Alta | `tests/login.robot` |
| Login invalido | Mensagem incorreta ou falha de seguranca | Medio | Media | Media | `tests/login.robot` |
| Cadastro | Falha no onboarding digital | Alto | Media | Alta | `tests/register.robot` |
| Campos obrigatorios | Cadastro com dados incompletos | Medio | Alta | Alta | `tests/register.robot` |
| Checkout | Interrupcao de transacao financeira | Alto | Media | Alta | `tests/checkout.robot` |
| Dados de teste | Exposicao de dado sensivel | Alto | Baixa | Alta | `docs/test-data-strategy.md` |

## Criterios de Priorizacao

- **Alto impacto:** afeta acesso, transacao, seguranca, compliance ou receita.
- **Alta probabilidade:** funcionalidade com historico de defeitos ou alta mudanca.
- **Alta prioridade:** deve compor smoke ou regressao critica.

## Recomendacao Executiva

Em produtos bancarios, autenticacao, cadastro e transacoes devem ser priorizados em smoke suite e monitorados em CI. Cenarios negativos e validacoes de formulario reduzem risco operacional e melhoram a confianca em releases frequentes.
