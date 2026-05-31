# Documentação Técnica — ETL Olympics

---

## 1. Arquitetura do Projeto

```
┌─────────────────────────────────────────────────────────────────┐
│                        ETL OLYMPICS                             │
│                                                                 │
│  ┌──────────┐    ┌──────────────────────┐    ┌─────────────┐   │
│  │  SOURCE  │    │      ORACLE DB       │    │   POWER BI  │   │
│  │          │    │                      │    │             │   │
│  │ CSV Files│───▶│ C##VICPROJECT07      │───▶│  Dashboard  │   │
│  │ (dados/) │    │                      │    │  (1.pbix)   │   │
│  │          │    │ ┌──────────────────┐ │    │             │   │
│  │ Summer   │    │ │  ETL Pipeline    │ │    └─────────────┘   │
│  │ Winter   │    │ │                  │ │                       │
│  │ Countries│    │ │ 1. checkdtype    │ │                       │
│  └──────────┘    │ │ 2. deletecolumns │ │                       │
│                  │ │ 3. checknulldata │ │                       │
│                  │ │ 4. completevalues│ │                       │
│                  │ │ 5. questions     │ │                       │
│                  │ └──────────────────┘ │                       │
│                  └──────────────────────┘                       │
└─────────────────────────────────────────────────────────────────┘
```

---

## 2. Schema do Banco de Dados

### 2.1 Usuários Oracle

| Usuário | Permissões | Uso |
|---------|-----------|-----|
| `C##VICPROJECT07` | DBA, UNLIMITED TABLESPACE | Schema principal do projeto |
| `C##VICPROJECT70` | DBA, UNLIMITED TABLESPACE | Schema auxiliar (versão 1 dos scripts) |

Os usuários `C##` indicam Container Database (CDB) users no Oracle Multitenant, o que explica o prefixo.

### 2.2 Tabela: `countriessd`

```sql
-- Schema pós-ETL
CREATE TABLE "C##VICPROJECT07"."countriessd" (
    "country"  VARCHAR2(100),   -- Nome completo do país (expandido de 50 para 100)
    "code"     VARCHAR2(50)     -- Código IOC de 3 letras
);
-- Registros: 220 (201 originais + 19 históricos adicionados)
-- Nulls: 0
```

**Colunas removidas:**
- `column1` — índice automático sem valor analítico
- `population` — dados ausentes para países históricos
- `gdp per capita` — dados ausentes para países históricos

### 2.3 Tabela: `summersd`

```sql
-- Schema pós-ETL
CREATE TABLE "C##VICPROJECT07"."summersd" (
    "year"       NUMBER(38),     -- Ano da edição olímpica
    "city"       VARCHAR2(50),   -- Cidade sede
    "sport"      VARCHAR2(50),   -- Esporte (agrupador)
    "discipline" VARCHAR2(50),   -- Disciplina (modalidade específica)
    "athlete"    VARCHAR2(50),   -- Nome do atleta
    "code"       VARCHAR2(50),   -- Código IOC do país (FK para countriessd)
    "gender"     VARCHAR2(50),   -- Gênero ('Men' ou 'Women')
    "event"      VARCHAR2(50),   -- Nome do evento específico
    "medal"      VARCHAR2(50),   -- Tipo de medalha (Gold/Silver/Bronze)
    "country"    VARCHAR2(100)   -- Nome do país (desnormalizado para BI)
);
-- Registros: 31.165
-- Nulls: 0 (pós-ETL)
```

**Coluna removida:**
- `column1` — índice automático

### 2.4 Tabela: `wintersd`

```sql
-- Schema pós-ETL
CREATE TABLE "C##VICPROJECT07"."wintersd" (
    "year"       NUMBER(38),
    "city"       VARCHAR2(50),
    "sport"      VARCHAR2(50),
    "discipline" VARCHAR2(50),
    "athlete"    VARCHAR2(50),
    "code"       VARCHAR2(50),
    "gender"     VARCHAR2(50),
    "event"      VARCHAR2(50),
    "medal"      VARCHAR2(50)
);
-- Registros: 5.770
-- Nulls: 0 (já completo na fonte)
```

---

## 3. Pipeline ETL — Detalhamento Técnico

### 3.1 Script 1 — Verificação de Tipos (`1-checkdtype.sql`)

**Objetivo**: Documentar os tipos de dados de cada coluna e identificar colunas candidatas à exclusão.

**O que verifica:**
- Tipos de dados por tabela
- Colunas sem valor analítico (`column1`, `population`, `gdp per capita`)
- Compatibilidade de tipos para JOINs entre tabelas

**Output esperado**: Mapa de tipos aprovado para prosseguir.

---

### 3.2 Script 2 — Remoção de Colunas (`2-deletecolumns.sql`)

**Objetivo**: Remover colunas desnecessárias antes das análises de qualidade.

**Operações:**
```sql
ALTER TABLE "countriessd" DROP COLUMN "column1";
ALTER TABLE "countriessd" DROP COLUMN "population";
ALTER TABLE "countriessd" DROP COLUMN "gdp per capita";
ALTER TABLE "summersd"    DROP COLUMN "column1";
ALTER TABLE "wintersd"    DROP COLUMN "column1";
```

**Justificativa técnica:**
- `column1`: gerada automaticamente pelo export do CSV como índice sequencial
- `population` / `gdp per capita`: sem dados para 18+ países históricos; não requeridos pelas perguntas de negócio

---

### 3.3 Script 3 — Diagnóstico de Nulos (`3-checknulldata.sql`)

**Objetivo**: Profiling completo de cada coluna usando funções PL/SQL reutilizáveis.

**Funções criadas:**

```sql
fn_count_distinct(p_table VARCHAR2, p_column VARCHAR2) RETURN NUMBER
-- Conta valores distintos em qualquer tabela/coluna via SQL dinâmico

fn_count_total(p_table VARCHAR2, p_column VARCHAR2) RETURN NUMBER
-- Conta total de registros não-nulos

fn_count_repeated(p_table VARCHAR2, p_column VARCHAR2) RETURN NUMBER
-- Conta registros que pertencem a grupos duplicados

fn_count_null(p_table VARCHAR2, p_column VARCHAR2) RETURN NUMBER
-- Conta valores NULL
```

**Importante**: Todas as funções devem ter `AUTHID CURRENT_USER` para funcionar com SQL dinâmico que referencia outros schemas no Oracle.

**Resultados do diagnóstico:**

| Tabela | Coluna | Total | Distintos | Repetidos | Nulos |
|--------|--------|-------|-----------|-----------|-------|
| countriessd | country | 201 | 201 | 0 | 0 |
| countriessd | code | 201 | 201 | 0 | 0 |
| summersd | year | 31.165 | 27 | 31.165 | 0 |
| summersd | city | 31.165 | 22 | 31.165 | 0 |
| summersd | sport | 31.165 | 43 | 31.165 | 0 |
| summersd | discipline | 31.165 | 67 | 31.165 | 0 |
| summersd | athlete | 31.165 | 22.759 | 13.674 | 0 |
| summersd | code | 31.161 | 147 | 31.137 | **4** |
| summersd | gender | 31.165 | 2 | 31.165 | 0 |
| summersd | event | 31.165 | 666 | 31.164 | 0 |
| summersd | medal | 31.165 | 3 | 31.165 | 0 |
| summersd | country | — | — | — | **5.423** |
| wintersd | year | 5.770 | 22 | 5.770 | 0 |
| wintersd | city | 5.770 | 19 | 5.770 | 0 |
| wintersd | sport | 5.770 | 7 | 5.770 | 0 |
| wintersd | discipline | 5.770 | 15 | 5.770 | 0 |
| wintersd | athlete | 5.770 | 3.761 | 3.136 | 0 |
| wintersd | code | 5.770 | 59 | — | 0 |
| wintersd | gender | 5.770 | 2 | 5.770 | 0 |
| wintersd | event | 5.770 | 83 | 5.770 | 0 |
| wintersd | medal | 5.770 | 3 | 5.770 | 0 |

---

### 3.4 Script 4 — Completar Valores (`4-completethevalues.sql`)

**Objetivo**: Resolver todos os valores nulos e ausentes identificados.

**Passo 1 — Expandir campo country:**
```sql
ALTER TABLE "C##VICPROJECT07"."countriessd" MODIFY "country" VARCHAR2(100);
```
Necessário para nomes históricos longos (ex: "Alemanha Ocidental (República Federal da Alemanha)").

**Passo 2 — Inserir países históricos em countriessd:**
```sql
INSERT ALL
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('UK',  'Reino Unido')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('EUN', 'Equipe Unificada')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('URS', 'União Soviética')
  -- ... + 16 países históricos adicionais
SELECT * FROM dual;
```

**Passo 3 — Corrigir 4 nulos de `code` no summersd:**
```sql
UPDATE "C##VICPROJECT07"."summersd"
SET "code" = 'UK'
WHERE "code" IS NULL;
```
Justificativa: Os 4 registros nulos são de Londres (cidade inglesa), e o contexto histórico indica Reino Unido.

**Passo 4 — Preencher country via JOIN com countriessd (UPDATE, não INSERT):**
```sql
UPDATE "C##VICPROJECT07"."summersd" s
SET s."country" = (
    SELECT c."country"
    FROM "C##VICPROJECT07"."countriessd" c
    WHERE c."code" = s."code"
)
WHERE s."country" IS NULL
AND s."code" IS NOT NULL;
```

---

### 3.5 Script 5 — Análise e Perguntas de Negócio (`5-questions.sql`)

**12 queries de análise** respondendo às perguntas de negócio. Ver [INSIGHTS.md](./INSIGHTS.md) para os resultados.

---

## 4. Relacionamentos entre Tabelas

```
countriessd          summersd              wintersd
┌─────────┐          ┌──────────┐          ┌──────────┐
│ code PK │◄─────────│ code FK  │          │ code FK  │─────────►(sem FK formal)
│ country │          │ year     │          │ year     │
└─────────┘          │ city     │          │ city     │
                     │ sport    │          │ sport    │
                     │ athlete  │          │ athlete  │
                     │ gender   │          │ gender   │
                     │ event    │          │ event    │
                     │ medal    │          │ medal    │
                     │ country  │          └──────────┘
                     └──────────┘
```

**Observação**: O Oracle não possui foreign key formal definida neste projeto — a integridade é garantida pelo ETL via UPDATE com subquery.

---

## 5. Fluxo de Execução

Execute os scripts nesta ordem exata no SQL Developer ou ferramenta equivalente:

```
1. GRANT_USERS.sql         → Criar e conceder permissões aos usuários
2. [Importar CSVs]         → Carregar dados brutos via SQL Developer Import
3. 1-checkdtype.sql        → Verificar tipos (read-only, sem alterações)
4. 2-deletecolumns.sql     → Executar DROP COLUMN
5. 3-checknulldata.sql     → Criar funções + executar diagnóstico
6. 4-completethevalues.sql → Executar ALTER, INSERT e UPDATE
7. 5-questions.sql         → Executar análises de negócio
```

**Atenção**: Execute um script completo antes de passar ao próximo. Em caso de erro em qualquer UPDATE/INSERT, use `ROLLBACK;` antes de corrigir e reexecutar.
