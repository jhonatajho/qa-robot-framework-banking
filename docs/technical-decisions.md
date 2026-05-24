# Decisoes Tecnicas

Este documento registra as principais escolhas do projeto e ajuda a defender a arquitetura em uma entrevista tecnica de QA Pleno/Nivel 2.

## Objetivo da Arquitetura

A suite foi organizada para demonstrar automacao web com manutencao simples, leitura orientada a negocio e rastreabilidade minima entre risco, massa e cenario automatizado.

## Robot Framework

Robot Framework foi escolhido por favorecer leitura por pessoas tecnicas e nao tecnicas, alem de permitir separacao clara entre cenario, keyword e implementacao tecnica.

## SeleniumLibrary

SeleniumLibrary foi usada por ser uma biblioteca consolidada para automacao web, com boa integracao ao Robot Framework, suporte a execucao local e compatibilidade com CI usando Chrome headless.

## Separacao de Camadas

| Camada | Arquivo/Pasta | Responsabilidade |
| --- | --- | --- |
| Testes | `tests/` | Descrever fluxos e validacoes de negocio |
| Keywords | `resources/keywords.robot` | Concentrar acoes reutilizaveis e regras de fluxo |
| Locators | `resources/locators.robot` | Centralizar seletores para reduzir custo de manutencao |
| Variaveis | `resources/variables.robot` | Definir configuracoes globais da suite |
| Dados | `test-data/users.json` | Manter massa ficticia fora dos cenarios |
| Estrategia | `docs/` | Documentar riscos, dados e evolucao |

## Keywords de Interacao

As keywords `Wait And Click`, `Wait And Input Text` e `Wait And Input Password` reduzem duplicacao e deixam o tratamento de sincronismo mais consistente. Essa abordagem evita que cada teste precise repetir esperas, limpeza de campo e remocao de overlays.

## Dados de Teste

A massa usa apenas dados ficticios e e-mails do dominio `example.com`. Para cadastro, o e-mail e gerado dinamicamente para reduzir colisao entre execucoes.

## Tratamento de Ambiente Publico

A aplicacao alvo e publica e pode exibir consentimento, anuncios ou pequenos atrasos. Por isso, a suite possui tratamento especifico para consentimento, remocao de overlays e timeouts explicitos.

## CI

O workflow do GitHub Actions executa a suite em Chrome headless e publica os relatorios do Robot Framework como artefatos. Isso permite avaliar falhas com evidencia tecnica mesmo fora da maquina local.

## Limites Conhecidos

- A aplicacao alvo nao representa um ambiente bancario real.
- Os dados de pagamento sao apenas preenchimento funcional em ambiente de pratica.
- A suite depende da disponibilidade externa de `automationexercise.com`.
- Validacoes de API, contrato e banco de dados estao fora do escopo atual.

## Evolucao Para Nivel Mais Forte

- Publicar o repositorio com Actions rodando em pull requests.
- Adicionar Allure ou ReportPortal para historico de execucoes.
- Criar execucao paralela com Pabot.
- Incluir testes de API para contratos de autenticacao e pagamento.
- Adicionar rastreabilidade por historia/requisito em tags ou documentacao.
