# Estrategia de Testes

## Contexto

Este projeto valida jornadas web representativas de um produto bancario digital usando a aplicacao publica Automation Exercise como alvo tecnico. O foco e demonstrar capacidade de estruturar uma suite automatizada clara, reutilizavel e adequada para apresentacao em entrevista QA Pleno/Senior.

## Objetivos

- Cobrir fluxos criticos de cliente: login, cadastro e transacao simulada.
- Validar cenarios positivos e negativos.
- Manter testes legiveis, independentes e rastreaveis.
- Gerar relatorios automatizados para analise tecnica e executiva.

## Abordagem

- **Camada de testes:** arquivos `.robot` com linguagem orientada a comportamento.
- **Camada de negocio:** keywords reutilizaveis em `resources/keywords.robot`.
- **Camada tecnica:** locators e variaveis centralizados.
- **Dados:** massa ficticia em `test-data/users.json`.
- **CI/CD:** GitHub Actions executando a suite e publicando relatorios.

## Tipos de Teste

| Tipo | Cobertura |
| --- | --- |
| Smoke | Login valido, cadastro e jornada critica |
| Regressao | Autenticacao, validacoes e checkout |
| Negativo | Login invalido e campos obrigatorios |
| E2E | Cadastro + carrinho + pagamento simulado |

## Criterios de Entrada

- Aplicacao alvo disponivel.
- Chrome instalado localmente ou no runner.
- Dependencias Python instaladas.
- Massa ficticia carregada do arquivo JSON.

## Criterios de Saida

- Suite executada com relatorios em `results/`.
- Falhas analisadas com evidencia em `log.html`.
- Bugs classificados por impacto funcional, risco e recorrencia.

## Riscos e Mitigacoes

- **Instabilidade da aplicacao publica:** manter timeouts explicitos e isolamento por teste.
- **Mudanca de seletores:** centralizar locators para reduzir custo de manutencao.
- **Colisao de dados:** gerar e-mails unicos para cadastro.
- **Ambiente CI diferente do local:** executar Chrome em modo headless com argumentos adequados.

## Evolucao Recomendada

- Integrar com Allure Report ou ReportPortal.
- Adicionar execucao paralela com Pabot.
- Criar suites por criticidade e tags de risco.
- Incluir testes de API para contratos de autenticacao e pagamento.
- Integrar evidencias com Jira, Xray ou Zephyr.
