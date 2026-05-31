# Problema de Negócio, Contexto e Solução

---

## 1. Contexto

### 1.1 O Universo Olímpico em Números

Os Jogos Olímpicos acontecem a cada 4 anos (Verão e Inverno) desde 1896 e 1924, respectivamente. São o maior evento esportivo do mundo, reunindo atletas de mais de 200 países em centenas de modalidades. Cada edição gera um volume imenso de dados históricos: quem ganhou, qual país representou, em qual esporte e ano.

Esses dados têm alto valor para:
- **Federações esportivas**: identificar países com potencial de crescimento
- **Comitês olímpicos nacionais**: avaliar desempenho histórico e tendências
- **Jornalistas e analistas esportivos**: contextualizar resultados atuais com histórico
- **Cientistas de dados e estudantes**: praticar ETL com dados reais e complexos

### 1.2 O Dataset

O dataset público Olympic Games contém:
- **SummerSD.csv**: todos os atletas medalhistas dos Jogos de Verão (1896–2020)
- **WinterSD.csv**: todos os atletas medalhistas dos Jogos de Inverno (1928–2022)
- **CountriesSD.csv**: tabela de referência com nome do país e código IOC

---

## 2. Problema de Negócio

### 2.1 Problema Central

> **Não é possível responder perguntas básicas sobre desempenho de países nos Jogos Olímpicos porque os dados estão incompletos e inconsistentes.**

Perguntas simples como "Qual o top 5 de países com mais medalhas de ouro na história?" não podem ser respondidas diretamente porque 17,4% dos registros de verão não têm país identificado — e esses registros pertencem a países históricos como União Soviética, Tchecoslováquia e Alemanha Oriental que existiram durante décadas de competição olímpica.

### 2.2 Problemas Identificados

| # | Problema | Impacto | Gravidade |
|---|----------|---------|-----------|
| 1 | 5.423 valores nulos na coluna `country` do summersd | Análises de país incorretas ou incompletas | Alta |
| 2 | 4 valores nulos na coluna `code` do summersd | 4 atletas sem país identificável | Média |
| 3 | 18 códigos de países não existem na tabela `countriessd` | JOINs retornam vazio para países históricos | Alta |
| 4 | Coluna `column1` redundante (apenas índice) em 3 tabelas | Dados desnecessários aumentando o tamanho | Baixa |
| 5 | Colunas `population` e `gdp per capita` incompletas | Análises demográficas não confiáveis | Média |
| 6 | Scripts de análise incompletos (só comentários) | Sem respostas às perguntas de negócio | Alta |

### 2.3 Detalhamento dos Países Históricos Ausentes

Esses 18 países/organizações competiram nos Jogos Olímpicos mas não existem mais como entidades políticas reconhecidas:

| Código | Nome | Período Ativo | Contexto |
|--------|------|---------------|---------|
| URS | União Soviética | 1952–1988 | Dissolvida em 1991 |
| GDR | Alemanha Oriental | 1968–1988 | Reunificação alemã 1990 |
| FRG | Alemanha Ocidental | 1968–1988 | Reunificação alemã 1990 |
| EUN | Equipe Unificada | 1992 | Ex-repúblicas soviéticas em transição |
| TCH | Tchecoslováquia | 1920–1992 | Divisão em Rep. Tcheca e Eslováquia |
| YUG | Iugoslávia | 1920–1992 | Dissolução em múltiplos países |
| BOH | Boêmia | 1900–1912 | Histórico, parte do Império Austro-Húngaro |
| ANZ | Australásia | 1908–1912 | Equipe combinada Austrália/Nova Zelândia |
| RU1 | Império Russo | 1900–1912 | Predecessor da União Soviética |
| ZZX | Participantes Independentes | Vários | Atletas sem nação reconhecida |
| IOP | Part. Olímpicos Independentes | Vários | Código alternativo para independentes |
| EUA | Estados Unidos | Histórico | Código alternativo ao 'USA' |
| ROU | Romênia | Histórico | Código alternativo ao 'ROM' |
| BWI | Fed. Índias Ocidentais | 1960 | Federação das Índias Ocidentais |
| SRB | Sérvia | Histórico | Código alternativo |
| MNE | Montenegro | Histórico | Independência em 2006 |
| SGP | Singapura | Histórico | Código alternativo ao 'SIN' |
| TTO | Trinidad e Tobago | Histórico | Código alternativo |

---

## 3. Solução

### 3.1 Abordagem ETL

A solução foi estruturada como um pipeline ETL sequencial em 5 fases, garantindo rastreabilidade e reversibilidade em cada etapa:

```
[EXTRACT]           [TRANSFORM]                    [LOAD]
CSV Files    →    Validação → Limpeza → Enrich   →  Oracle DB  →  Power BI
```

### 3.2 Fases da Solução

**Fase 1 — Diagnóstico de Tipos (`1-checkdtype.sql`)**
- Verificação dos tipos de dados de cada coluna em todas as tabelas
- Identificação de colunas candidatas à exclusão (`column1`, `population`, `gdp per capita`)
- Mapeamento do schema definitivo

**Fase 2 — Limpeza Estrutural (`2-deletecolumns.sql`)**
- Exclusão da coluna `column1` nas 3 tabelas (índice redundante)
- Exclusão de `population` e `gdp per capita` da tabela `countriessd`
- Decisão: dados demográficos incompletos por ano — risco de análises enganosas

**Fase 3 — Diagnóstico de Nulos (`3-checknulldata.sql`)**
- Criação de 4 funções PL/SQL reutilizáveis para profiling
- Mapeamento completo de nulos, distintos, totais e duplicatas por coluna
- Identificação precisa dos 5.423 nulos e 18 códigos problemáticos

**Fase 4 — Completar Valores (`4-completethevalues.sql`)**
- `ALTER TABLE countriessd MODIFY country VARCHAR2(100)` — ampliar campo para nomes históricos longos
- `INSERT` dos 19 países históricos na tabela `countriessd` (inclui 'UK')
- `UPDATE summersd SET country = (subquery) WHERE country IS NULL` — enriquecer via JOIN
- `UPDATE summersd SET code = 'UK' WHERE code IS NULL` — corrigir os 4 nulos de código

**Fase 5 — Análise (`5-questions.sql`)**
- Queries completas respondendo às 12 perguntas de negócio definidas
- Análises de medalhas, atletas, países e esportes

### 3.3 Resultado Final

Após o pipeline:

| Métrica | Antes | Depois |
|---------|-------|--------|
| Nulos em `country` (verão) | 5.423 (17,4%) | 0 (0%) |
| Nulos em `code` (verão) | 4 | 0 |
| Países na tabela referência | 201 | 220 |
| Códigos sem referência | 18 | 0 |
| Perguntas de negócio respondidas | 0 | 12 |

---

## 4. Decisões de Design

### 4.1 Por que excluir `population` e `gdp per capita`?

Esses dados existiam apenas para os países modernos e não para os históricos. Adicionar valores para os países históricos (ex: PIB da União Soviética em 1960) exigiria pesquisa histórica extensa e introduziria imprecisões. Como as perguntas de negócio definidas não requerem dados demográficos, a exclusão foi a decisão mais segura.

### 4.2 Por que usar UPDATE em vez de INSERT para o summersd?

O `summersd` já contém registros dos atletas — o que estava faltando era apenas o nome do país em registros onde o código estava preenchido mas o nome não. Um `INSERT` criaria registros novos e falsos. O `UPDATE` preenche o gap no registro existente, mantendo a integridade dos dados.

### 4.3 Por que manter `country` no summersd se há o `code`?

Para facilitar análises em linguagem natural no Power BI. Exibir "União Soviética" é mais claro que "URS" para usuários finais. O campo `country` serve como coluna desnormalizada para visualização.
