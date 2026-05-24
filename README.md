# QA Robot Framework Banking Portfolio

Projeto de automacao web com Robot Framework, SeleniumLibrary, Chrome e GitHub Actions, criado para demonstrar uma abordagem profissional de QA em um contexto bancario/financeiro.

Aplicacao alvo: https://automationexercise.com

Nivel pretendido: QA Pleno / Nivel 2, com foco em organizacao, manutencao, CI, risco e evidencias.

## Objetivo

Validar jornadas criticas de autenticacao, onboarding de cliente e transacao simulada, com foco em organizacao, legibilidade, rastreabilidade e boas praticas esperadas para QA Pleno/Senior.

## Escopo Automatizado

- Login valido
- Login invalido
- Cadastro de novo cliente
- Validacao de campos obrigatorios
- Fluxo de compra simulando transacao com cartao

## Estrutura

```text
qa-robot-framework-banking/
├── tests/
├── resources/
├── test-data/
├── results/
├── docs/
├── .github/workflows/
├── README.md
├── requirements.txt
└── .gitignore
```

## Como Executar Localmente

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
robot --outputdir results tests
```

Para executar em modo headless:

```bash
robot --outputdir results --variable HEADLESS:true tests
```

Tambem e possivel usar os atalhos do `Makefile`:

```bash
make install
make dryrun
make test-headless
make smoke
make critical
make negative
```

## Relatorios

Apos a execucao, os arquivos abaixo sao gerados em `results/`:

- `report.html`: resumo executivo da execucao
- `log.html`: evidencias detalhadas por keyword
- `output.xml`: resultado tecnico para integracoes
- screenshots em falhas, quando gerados pelo SeleniumLibrary

## Boas Praticas Aplicadas

- Separacao entre testes, keywords, variaveis, locators e massa
- Keywords orientadas a negocio e reutilizaveis
- Keywords tecnicas para sincronismo e interacao segura com elementos
- Massa ficticia centralizada em JSON
- Tags para smoke, e2e, negativo, validacao e trilha critica
- Pipeline CI com publicacao de evidencias
- Documentacao de estrategia, LGPD, dados, riscos e decisoes tecnicas

## Documentacao Tecnica

- `docs/test-strategy.md`: estrategia de testes e criterio de evolucao
- `docs/risk-matrix.md`: matriz de risco por jornada
- `docs/test-data-strategy.md`: estrategia de dados e LGPD
- `docs/technical-decisions.md`: decisoes tecnicas para defesa em entrevista

## Observacoes de Entrevista

Este projeto usa uma aplicacao publica de pratica. Em um ambiente bancario real, a suite seria integrada a ambientes controlados, dados sinteticos aprovados, mascaramento de logs, gestao de segredos, rastreabilidade com historias/requisitos e execucao segmentada por risco.
