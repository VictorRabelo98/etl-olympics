# ETL Olympics — Documentação Principal

> Projeto de Engenharia de Dados: Extração, Limpeza e Análise dos Jogos Olímpicos (1896–2022)

---

## O Projeto em Uma Frase

Transformar dados brutos e incompletos de 125 anos de Jogos Olímpicos em uma base analítica confiável, integrada ao Power BI, capaz de responder perguntas de negócio sobre medalhas, atletas e países.

---

## Storytelling

### O ponto de partida

Os Jogos Olímpicos são o maior evento esportivo do mundo. Desde Atenas 1896, bilhões de pessoas acompanham atletas representando seus países na busca pela excelência. Por trás de cada medalha, há décadas de história — países que existiram e desapareceram, atletas que competiram em múltiplas edições, esportes que entraram e saíram do programa.

Quando se tenta analisar esses dados, a história revela sua complexidade: a União Soviética ganhou centenas de medalhas, mas não existe mais. A Alemanha competiu como dois países durante décadas. Atletas sem país participaram de jogos específicos. Esses fatos históricos se tornam ruído nos dados — e ruído gera respostas erradas.

### O desafio

Foi encontrado um dataset público com os resultados dos Jogos Olímpicos de Verão (31.165 registros) e de Inverno (5.770 registros). Ao primeiro olhar, parecia completo. Mas ao mergulhar nos dados, o problema ficou claro:

- **17,4% dos atletas do verão não tinham país identificado** (5.423 valores nulos)
- **18 códigos de países não existiam na tabela de referência** — todos históricos
- **A coluna `column1` era apenas um índice redundante** sem valor analítico
- **As perguntas de negócio não tinham respostas** — os scripts de análise estavam incompletos

### A solução

O projeto foi estruturado como um pipeline ETL em 5 fases, executado no Oracle Database com validação em cada etapa, culminando em um dashboard no Power BI.

---

## Índice de Documentação

| Documento | Descrição |
|-----------|-----------|
| [BUSINESS_PROBLEM.md](./BUSINESS_PROBLEM.md) | Problema de negócio, contexto e solução detalhada |
| [TECHNICAL_DOCUMENTATION.md](./TECHNICAL_DOCUMENTATION.md) | Arquitetura, pipeline ETL e decisões técnicas |
| [DATA_QUALITY_REPORT.md](./DATA_QUALITY_REPORT.md) | Relatório completo de qualidade dos dados |
| [STACK.md](./STACK.md) | Stack tecnológica utilizada |
| [INSIGHTS.md](./INSIGHTS.md) | Insights analíticos dos dados olímpicos |
| [CHANGES_EXPLAINED.md](./CHANGES_EXPLAINED.md) | Erros encontrados, correções e justificativas |

---

## Estrutura do Projeto

```
etl-olympics/
├── docs/                          # Documentação completa (este diretório)
├── sql_corrected/                 # Scripts SQL corrigidos (versão limpa)
└── project-etl-olympics/
    ├── dados/                     # Dados brutos originais (fonte)
    │   ├── SummerSD.csv           # Jogos de Verão (fonte)
    │   ├── WinterSD.csv           # Jogos de Inverno (fonte)
    │   └── CountriesSD.csv        # Países de referência (fonte)
    ├── csv/                       # Dados processados/limpos
    │   ├── summersd.csv           # Verão pós-ETL
    │   ├── wintersd.csv           # Inverno pós-ETL
    │   └── countriessd.csv        # Países expandido (220 registros)
    ├── sql/                       # Scripts SQL — versão 1 (schema VICPROJECT70)
    ├── sql1/                      # Scripts SQL — versão 2 (schema VICPROJECT07)
    └── pwbi/
        └── 1.pbix                 # Dashboard Power BI
```

---

## Resumo dos Dados

| Dataset | Registros | Período | Nulos |
|---------|-----------|---------|-------|
| Verão (summersd) | 31.165 | 1896–2020 | 5.423 no campo country |
| Inverno (wintersd) | 5.770 | 1928–2022 | 0 |
| Países (countriessd) | 220 | — | 0 (pós-ETL) |

---

## Status do Pipeline

| Fase | Script | Status |
|------|--------|--------|
| 1. Verificação de tipos | `1-checkdtype.sql` | Concluído |
| 2. Remoção de colunas redundantes | `2-deletecolumns.sql` | Concluído |
| 3. Diagnóstico de nulos | `3-checknulldata.sql` | Concluído |
| 4. Completar valores ausentes | `4-completethevalues.sql` | Concluído |
| 5. Análise e perguntas de negócio | `5-questions.sql` | Concluído |
| 6. Dashboard Power BI | `1.pbix` | Concluído |
