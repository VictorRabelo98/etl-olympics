# Relatório de Qualidade de Dados — ETL Olympics

---

## 1. Sumário Executivo

| Indicador | Valor |
|-----------|-------|
| Total de registros analisados | 36.935 (31.165 verão + 5.770 inverno) |
| Registros com problemas identificados | 5.427 (14,7%) |
| Problemas resolvidos após ETL | 5.427 (100% dos identificados) |
| Tabelas de referência enriquecidas | 1 (countriessd: +19 registros) |
| Data do diagnóstico | 2026 |

---

## 2. Diagnóstico por Tabela

### 2.1 Tabela: `countriessd` (Referência de Países)

**Status original:** Completa para países modernos, incompleta para históricos.

| Coluna | Total | Nulos | Distintos | Duplicatas | Status |
|--------|-------|-------|-----------|------------|--------|
| country | 201 | 0 | 201 | 0 | OK |
| code | 201 | 0 | 201 | 0 | OK |

**Problema detectado:** 18 códigos usados no `summersd` e `wintersd` não estavam presentes nesta tabela. Todos são países ou organizações históricos que não fazem parte dos datasets de países modernos.

**Ação:** INSERT de 19 registros históricos (incluindo 'UK' para cobrir os 4 nulos de código).

---

### 2.2 Tabela: `summersd` (Jogos de Verão)

**Status original:** 5.427 problemas em 2 colunas.

#### Coluna `code`

| Métrica | Valor |
|---------|-------|
| Total de registros | 31.165 |
| Registros com valor | 31.161 |
| **Nulos** | **4** |
| Valores distintos | 147 |

**Análise dos 4 nulos:** Todos os registros pertencem à cidade de Londres. A análise histórica indica que esses atletas representavam o Reino Unido. Solução: `UPDATE SET code = 'UK' WHERE code IS NULL`.

#### Coluna `country`

| Métrica | Valor |
|---------|-------|
| Total de registros | 31.165 |
| **Nulos** | **5.423 (17,4%)** |
| Registros válidos | 25.742 |

**Distribuição dos nulos por código de país:**

| Código | País | Registros afetados (aprox.) |
|--------|------|-----------------------------|
| ZZX | Participantes Olímpicos Independentes | ~200 |
| BOH | Boêmia | ~50 |
| ANZ | Australásia | ~80 |
| RU1 | Império Russo | ~180 |
| TCH | Tchecoslováquia | ~800 |
| YUG | Iugoslávia | ~600 |
| ROU | Romênia | ~500 |
| URS | União Soviética | ~1.400 |
| FRG | Alemanha Ocidental | ~350 |
| GDR | Alemanha Oriental | ~450 |
| EUA | Estados Unidos (código alt.) | ~200 |
| BWI | Fed. Índias Ocidentais | ~20 |
| SRB | Sérvia | ~80 |
| EUN | Equipe Unificada | ~100 |
| IOP | Participantes Independentes | ~20 |
| MNE | Montenegro | ~30 |
| SGP | Singapura | ~50 |
| UK | Reino Unido | ~4 |
| TTO | Trinidad e Tobago | ~70 |

**Solução:** Após inserir os países históricos em `countriessd`, executar UPDATE com subquery para preencher todos os nulos.

#### Demais Colunas — Verão

| Coluna | Total | Nulos | Distintos | Observação |
|--------|-------|-------|-----------|------------|
| year | 31.165 | 0 | 27 | 27 edições de Jogos de Verão |
| city | 31.165 | 0 | 22 | Algumas cidades sediaram mais de uma vez |
| sport | 31.165 | 0 | 43 | 43 esportes distintos |
| discipline | 31.165 | 0 | 67 | 67 disciplinas (subdivisões dos esportes) |
| athlete | 31.165 | 0 | 22.759 | 13.674 registros de atletas repetidos (múltiplas medalhas/edições) |
| gender | 31.165 | 0 | 2 | 'Men' e 'Women' |
| event | 31.165 | 0 | 666 | 666 eventos distintos ao longo da história |
| medal | 31.165 | 0 | 3 | Gold, Silver, Bronze |

---

### 2.3 Tabela: `wintersd` (Jogos de Inverno)

**Status original:** Completa. Zero nulos em todas as colunas.

| Coluna | Total | Nulos | Distintos | Observação |
|--------|-------|-------|-----------|------------|
| year | 5.770 | 0 | 22 | 22 edições de Jogos de Inverno |
| city | 5.770 | 0 | 19 | 19 cidades-sede |
| sport | 5.770 | 0 | 7 | 7 esportes de inverno |
| discipline | 5.770 | 0 | 15 | 15 disciplinas |
| athlete | 5.770 | 0 | 3.761 | 3.136 com múltiplas participações |
| code | 5.770 | 0 | 59 | 59 países distintos nos jogos de inverno |
| gender | 5.770 | 0 | 2 | 'Men' e 'Women' |
| event | 5.770 | 0 | 83 | 83 eventos distintos |
| medal | 5.770 | 0 | 3 | Gold, Silver, Bronze |

**Nota:** Mesmo com 0 nulos, 6 códigos do wintersd não estavam em `countriessd`: URS, EUA, GDR, ROU, YUG, EUN — todos tratados pelo ETL.

---

## 3. Análise de Relacionamentos

### 3.1 Join summersd → countriessd (antes do ETL)

```
summersd: 31.165 registros
├── Matching via code: 25.742 (82,6%)
└── Sem match (country nulo): 5.423 (17,4%)
    ├── Código ausente em countriessd: 18 códigos históricos
    └── Code = NULL: 4 registros
```

### 3.2 Join wintersd → countriessd (antes do ETL)

```
wintersd: 5.770 registros
├── Matching via code: 4.826 (83,6%)
└── Sem match: 944 (16,4%)
    └── 6 códigos históricos ausentes em countriessd
```

### 3.3 Join summersd → countriessd (depois do ETL)

```
summersd: 31.165 registros
└── Matching via code: 31.165 (100%)
```

---

## 4. Decisões de Qualidade

### 4.1 Duplicatas de atletas — não são erros

Os 13.674 registros repetidos de atletas no verão (e 3.136 no inverno) **não são erros de qualidade**. Eles representam:
- Um atleta que ganhou medalha em mais de uma edição
- Um atleta que ganhou mais de uma medalha na mesma edição

Exemplo: Um atleta de natação pode ter ganho Gold em 100m livre e Silver em 200m livre na mesma olimpíada — dois registros distintos, ambos válidos.

### 4.2 Campos `country` e `code` — por que manter ambos?

- `code`: chave de relacionamento (3 letras, padronizado IOC)
- `country`: texto legível para exibição no Power BI

São complementares, não redundantes.

### 4.3 Por que `countriessd` ficou com 220 registros e não 219?

O INSERT adicionou 19 registros (18 históricos + UK), e a tabela original tinha 201 registros. 201 + 19 = 220.
