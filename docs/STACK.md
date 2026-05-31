# Stack Tecnológica — ETL Olympics

---

## Visão Geral

```
┌─────────────────────────────────────────────────────┐
│                   DATA SOURCES                      │
│              CSV Files (3 arquivos)                 │
└───────────────────────┬─────────────────────────────┘
                        │
                        ▼
┌─────────────────────────────────────────────────────┐
│               DATABASE LAYER                        │
│                                                     │
│  Oracle Database (CDB — Container Database)         │
│  ├── Dialect: Oracle PL/SQL                         │
│  ├── Schema: C##VICPROJECT07                        │
│  └── Ferramentas: SQL Developer / Oracle SQL*Plus   │
└───────────────────────┬─────────────────────────────┘
                        │
                        ▼
┌─────────────────────────────────────────────────────┐
│               VISUALIZATION LAYER                   │
│                                                     │
│  Microsoft Power BI Desktop                         │
│  └── Arquivo: 1.pbix                                │
└─────────────────────────────────────────────────────┘
```

---

## Componentes da Stack

### 1. Oracle Database

| Atributo | Detalhe |
|----------|---------|
| Versão sugerida | Oracle 21c / 19c (CDB mode) |
| Tipo | Container Database (CDB) |
| Usuários | C##VICPROJECT07, C##VICPROJECT70 |
| Dialeto | Oracle PL/SQL |
| Recurso principal | `EXECUTE IMMEDIATE` para SQL dinâmico |
| Recurso PL/SQL | `CREATE OR REPLACE FUNCTION` com `AUTHID CURRENT_USER` |
| Ferramenta de acesso | Oracle SQL Developer (recomendado) |

**Por que Oracle?**
Oracle é amplamente utilizado em ambientes corporativos, especialmente para projetos de dados legados e BI. O suporte nativo a PL/SQL permite criar funções reutilizáveis de profiling sem dependências externas.

**Conceito CDB User (`C##` prefix):**
No Oracle 12c+, usuários comuns em Container Database precisam do prefixo `C##`. Isso permite que o usuário acesse múltiplos pluggable databases (PDB) dentro do mesmo container.

---

### 2. Oracle PL/SQL

| Recurso | Uso no Projeto |
|---------|---------------|
| `CREATE OR REPLACE FUNCTION` | Funções de profiling reutilizáveis |
| `EXECUTE IMMEDIATE` | SQL dinâmico para consultas parametrizadas |
| `AUTHID CURRENT_USER` | Acesso a tabelas em schemas diferentes do owner |
| `INSERT ALL ... SELECT FROM DUAL` | Insert de múltiplos registros em uma operação |
| `ALTER TABLE ... DROP COLUMN` | Remoção de colunas desnecessárias |
| `ALTER TABLE ... MODIFY` | Alteração de tipo/tamanho de coluna |
| `UPDATE ... SET ... WHERE` | Preenchimento de valores nulos via subquery |

---

### 3. Microsoft Power BI

| Atributo | Detalhe |
|----------|---------|
| Arquivo | `project-etl-olympics/pwbi/1.pbix` |
| Versão | Power BI Desktop |
| Conexão | Direct import dos dados tratados |
| Visualizações | Medalhas por país, tendências por ano, participação por gênero |

**Por que Power BI?**
Integração nativa com Oracle Database, interface visual drag-and-drop para criação de dashboards, e compatibilidade com o ambiente corporativo onde Oracle é a stack de dados.

---

### 4. CSV (Formato de Dados)

| Dataset | Arquivo Fonte | Arquivo Processado |
|---------|--------------|-------------------|
| Verão | `dados/SummerSD.csv` | `csv/summersd.csv` |
| Inverno | `dados/WinterSD.csv` | `csv/wintersd.csv` |
| Países | `dados/CountriesSD.csv` | `csv/countriessd.csv` |

**Encoding:** UTF-8 (necessário para caracteres especiais nos nomes históricos como "Tchecoslováquia", "Alemanha Ocidental")

---

### 5. Git / Controle de Versão

| Atributo | Detalhe |
|----------|---------|
| Plataforma | GitHub |
| Repositório | victorrabelo98/etl-olympics |
| Branch principal | `main` |
| Branch de desenvolvimento | `claude/project-restructure-docs-euuqY` |

---

## Requisitos para Execução

### Ambiente Oracle

```
Oracle Database 19c ou superior (modo CDB)
Oracle SQL Developer 21.x ou superior
```

### Ordem de Instalação

```
1. Instalar Oracle Database (CDB habilitado)
2. Executar GRANT_USERS.sql como SYSDBA
3. Conectar como C##VICPROJECT07
4. Importar CSVs via SQL Developer (Import Wizard)
5. Executar scripts ETL na ordem: 1 → 2 → 3 → 4 → 5
6. Conectar Power BI ao Oracle e abrir 1.pbix
```

---

## Alternativas Consideradas

| Ferramenta | Por que não foi usada |
|------------|----------------------|
| PostgreSQL | Projeto já iniciado com Oracle; migração desnecessária |
| Python/Pandas | ETL direto no banco foi preferido para aproveitar SQL nativo |
| dbt | Overhead de configuração desnecessário para projeto single-developer |
| Tableau | Power BI já disponível no ambiente |
