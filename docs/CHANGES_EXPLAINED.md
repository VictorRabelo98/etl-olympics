# O que foi alterado, por quê, e qual erro foi corrigido

> Esta é a última fase do processo de documentação.
> Cada seção descreve um arquivo do `sql_corrected/` comparado ao `sql1/` (original),
> explica o problema conceitual e documenta a correção.

---

## Arquivo: `2-deletecolumns.sql`

### Erro corrigido: Nome de arquivo com typo

**Original:** `sql1/2-deleteclumns.sql`
**Corrigido:** `sql_corrected/2-deletecolumns.sql`

**Problema:**
O nome `deleteclumns` é um erro de digitação de `deletecolumns`. Embora não cause falha funcional no banco de dados (o Oracle executa o conteúdo independente do nome do arquivo), causa problemas em pipelines automatizados, documentação e manutenção — se alguém procurar o arquivo pelo nome esperado `deletecolumns`, não o encontrará.

**Conceito:** Convenções de nomenclatura são parte do contrato de software. Arquivos mal nomeados geram dívida técnica.

---

**Erro corrigido: SQL sem terminadores explícitos**

**Original:**
```sql
ALTER TABLE "C##VICPROJECT07"."countriessd" DROP COLUMN "column1";
ALTER TABLE "C##VICPROJECT07"."summersd"   DROP COLUMN "column1";
-- sem verificação pós-execução
```

**Corrigido:**
```sql
ALTER TABLE "C##VICPROJECT07"."countriessd" DROP COLUMN "column1";
ALTER TABLE "C##VICPROJECT07"."countriessd" DROP COLUMN "population";
ALTER TABLE "C##VICPROJECT07"."countriessd" DROP COLUMN "gdp per capita";
ALTER TABLE "C##VICPROJECT07"."summersd"    DROP COLUMN "column1";
ALTER TABLE "C##VICPROJECT07"."wintersd"    DROP COLUMN "column1";

-- Query de verificação adicionada
SELECT column_name FROM all_tab_columns WHERE owner = 'C##VICPROJECT07' ...
```

**O que foi adicionado:** Query de verificação ao final para confirmar que os DROP COLUMN foram executados. No original, não havia como confirmar o resultado sem executar queries manuais separadas.

---

## Arquivo: `3-checknulldata.sql`

### Erro corrigido 1: `AUTHID CURRENT_USER` ausente em 3 funções

**Original:**
```sql
-- Apenas fn_count_distinct tinha AUTHID CURRENT_USER
CREATE OR REPLACE FUNCTION fn_count_distinct (...) AUTHID CURRENT_USER ...

-- fn_count_total NÃO tinha
CREATE OR REPLACE FUNCTION fn_count_total (...)
RETURN NUMBER
IS  -- << sem AUTHID CURRENT_USER
    v_result NUMBER;
...

-- fn_count_repeated NÃO tinha
CREATE OR REPLACE FUNCTION fn_count_repeated (...)
RETURN NUMBER
IS  -- << sem AUTHID CURRENT_USER

-- fn_count_null NÃO tinha
CREATE OR REPLACE FUNCTION fn_count_null (...)
RETURN NUMBER
IS  -- << sem AUTHID CURRENT_USER
```

**Corrigido:**
```sql
CREATE OR REPLACE FUNCTION fn_count_total (...)
RETURN NUMBER
AUTHID CURRENT_USER  -- << adicionado
IS
...

CREATE OR REPLACE FUNCTION fn_count_repeated (...)
RETURN NUMBER
AUTHID CURRENT_USER  -- << adicionado
IS
...

CREATE OR REPLACE FUNCTION fn_count_null (...)
RETURN NUMBER
AUTHID CURRENT_USER  -- << adicionado
IS
...
```

**Conceito Oracle — Por que isso causa erro:**
No Oracle, quando uma função usa `EXECUTE IMMEDIATE` (SQL dinâmico) para acessar tabelas de outro schema, o Oracle valida as permissões de acesso no momento da **execução**, não da compilação.

- **Sem `AUTHID CURRENT_USER`** (padrão `DEFINER RIGHTS`): o SQL dinâmico é executado com os direitos do *dono da função* — que pode não ter acesso às tabelas do schema `C##VICPROJECT07`.
- **Com `AUTHID CURRENT_USER`** (Invoker Rights): o SQL dinâmico é executado com os direitos de *quem chama a função* — que tem acesso porque está conectado ao schema correto.

**Resultado sem a correção:** `ORA-00942: table or view does not exist` ao chamar `fn_count_total`, `fn_count_repeated` ou `fn_count_null` de um schema diferente do owner da função.

---

### Erro corrigido 2: Terminadores `/` ausentes após funções PL/SQL

**Original:**
```sql
CREATE OR REPLACE FUNCTION fn_count_distinct (...) ...
BEGIN
    ...
    RETURN v_result;
END;
-- sem /

CREATE OR REPLACE FUNCTION fn_count_total (...) ...
BEGIN
    ...
    RETURN v_result;
END;
-- sem /
```

Apenas `fn_count_null` tinha o `/` no original.

**Corrigido:**
```sql
CREATE OR REPLACE FUNCTION fn_count_distinct (...) ...
BEGIN
    ...
    RETURN v_result;
END fn_count_distinct;
/  -- << adicionado

CREATE OR REPLACE FUNCTION fn_count_total (...) ...
BEGIN
    ...
    RETURN v_result;
END fn_count_total;
/  -- << adicionado
```

**Conceito Oracle — Por que `/` é necessário:**
No Oracle SQL*Plus e SQL Developer, blocos PL/SQL (funções, procedures, packages) precisam ser terminados com `/` em uma linha separada para indicar ao parser que o bloco PL/SQL terminou e deve ser compilado. Sem o `/`, o SQL Developer pode não executar o bloco corretamente dependendo da versão, ou pode concatenar o próximo statement ao bloco atual causando erros de sintaxe.

**Bônus corrigido:** adicionado o nome da função após `END` (ex: `END fn_count_distinct;`). É boa prática em PL/SQL — facilita leitura em funções longas e o Oracle valida que o nome bate com a declaração.

---

### Erro corrigido 3: Definições duplicadas em comentários malformados

**Original:** `fn_count_distinct` estava definida **4 vezes** no arquivo — 1 ativa e 3 dentro de blocos de comentários. O problema: os blocos `/* ... */` continham `/` solteiros que podiam ser interpretados como terminadores fora do comentário dependendo do parser.

**Corrigido:** Removidas as 3 definições redundantes comentadas. O arquivo mantém apenas 1 definição limpa de cada função.

**Conceito:** Código comentado repetido é ruído. Se existe necessidade de histórico, use git (o controle de versão registra toda evolução). Deixar versões antigas comentadas aumenta o tamanho do arquivo, confunde o leitor e pode causar bugs de parser.

---

## Arquivo: `4-completethevalues.sql`

### Erro corrigido 1: Nome de arquivo com typo

**Original:** `sql1/4-comletethevalues.sql`
**Corrigido:** `sql_corrected/4-completethevalues.sql`

**Problema:** `comletethevalues` → `completethevalues`. Mesmo conceito do arquivo 2: typo no nome gera problemas de rastreabilidade e automação.

---

### Erro corrigido 2 (CRÍTICO): INSERT usado onde UPDATE era necessário

Este é o erro mais grave do projeto. O código original tentou fazer:

**Original (ERRADO):**
```sql
-- O PRÓPRIO CÓDIGO COMENTAVA QUE ERA ERRADO:
-- /*----WRONG WAY TO DO, YOU USE INSERT ANS MUST USE UPDATE-----*/

INSERT ALL
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('EUN', 'Equipe Unificada')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('ZZX', 'Participantes Olímpicos Independentes')
  -- ...
SELECT * FROM dual;
```

**Corrigido:**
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

**Conceito — Diferença entre INSERT e UPDATE:**

| Operação | O que faz | Quando usar |
|----------|-----------|-------------|
| `INSERT` | Cria um registro **novo** na tabela | Quando o dado não existe ainda |
| `UPDATE` | Modifica um campo em um registro **existente** | Quando o registro existe mas um campo está vazio/errado |

**Por que o INSERT estava errado aqui:**
O `summersd` já continha os registros dos atletas — cada linha era um atleta real com medalha real. O problema era apenas que o campo `country` estava NULL. Um `INSERT` criaria linhas novas e falsas (sem year, city, sport, athlete, event, medal preenchidos), duplicando e corrompendo os dados. O UPDATE localiza cada registro onde `country IS NULL` e preenche o campo usando um JOIN com a tabela de países.

**O código original inclusive fez o INSERT por engano, percebeu o erro, e adicionou um DELETE + ROLLBACK nos comentários para desfazer** — evidência de que o autor identificou o problema mas não o corrigiu definitivamente no arquivo.

---

### Erro corrigido 3: 'UK' ausente no INSERT dos países históricos

**Original:** O código `4-comletethevalues.sql` do `sql1/` atualizava os NULLs de `code` para 'UK' (`UPDATE ... SET code = 'UK' WHERE code IS NULL`), mas o INSERT na tabela `countriessd` não incluía a entrada para 'UK'. Isso significava que ao tentar fazer o JOIN na query de UPDATE de `country`, os registros com `code = 'UK'` continuariam com `country = NULL` porque 'UK' não estava em `countriessd`.

**Corrigido:** Adicionado `INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('UK', 'Reino Unido')` como primeiro registro no INSERT ALL.

---

### Melhoria: Query de verificação final unificada

**Original:** Sem verificação de resultado.

**Adicionado:**
```sql
SELECT
    'countriessd' AS tabela,
    SUM(CASE WHEN "country" IS NULL THEN 1 ELSE 0 END) AS null_country,
    ...
FROM "C##VICPROJECT07"."countriessd"
UNION ALL
SELECT 'summersd' ...
UNION ALL
SELECT 'wintersd' ...
```

Query única que confirma 0 nulos em todas as tabelas. Um script ETL sem verificação de resultado é um script incompleto.

---

## Arquivo: `5-questions.sql`

### Erro corrigido: Arquivo sem queries (apenas comentários)

**Original:**
```sql
/*number of countries 
most repeated -
less ''-
which didnt participeted from olimpics views
...
*/

/* medals 
 * total of the 3 medals 
 * which top 5 country win more medals 
 * which top 5 country win less medals 
 */
```

O arquivo original era apenas uma lista de perguntas em texto nos comentários. **Nenhuma query foi implementada.**

**Corrigido:** 12 queries analíticas completas cobrindo todos os temas identificados nos comentários originais:
- Países: Q1–Q4, Q11 (contagem, top 5 mais/menos medalhas, exclusivos verão/inverno)
- Atletas: Q5–Q8 (participação por ano, mais edições, mais medalhas, países com mais atletas)
- Esportes: Q9, Q12 (mais medalhas, evolução por edição)
- Gênero: Q10 (distribuição temporal, participação feminina por esporte)

**Conceito:** Um script de análise sem queries é um backlog, não um entregável. A última fase do ETL é a que gera valor de negócio — sem ela, todo o trabalho de limpeza não tem saída.

---

## Arquivo: `GRANT_USERS.sql`

### Erro corrigido: Falta de ponto-e-vírgula nos GRANT statements

**Original:**
```sql
GRANT DBA TO C##VICPROJECT07       -- << sem ponto-e-vírgula
GRANT UNLIMITED TABLESPACE TO C##VICPROJECT07  -- << sem ponto-e-vírgula
```

**Corrigido:**
```sql
GRANT DBA TO C##VICPROJECT07;
GRANT UNLIMITED TABLESPACE TO C##VICPROJECT07;
```

**Conceito:** Em Oracle SQL, `;` é obrigatório para encerrar statements DML/DDL quando executados em bloco. Sem o `;`, o SQL Developer pode interpretar os dois statements como um único statement malformado, gerando `ORA-00911: invalid character` ou `ORA-00933: SQL command not properly ended`.

---

### Melhoria: GRANT de SELECT cross-schema adicionado

**Original:** Sem GRANT cross-schema.

**Adicionado:**
```sql
GRANT SELECT ON "C##VICPROJECT70"."countriessd" TO C##VICPROJECT07;
GRANT SELECT ON "C##VICPROJECT07"."countriessd" TO C##VICPROJECT70;
```

Os dois schemas precisam se cruzar porque os scripts `sql/` usam `C##VICPROJECT70` e os scripts `sql1/` usam `C##VICPROJECT07`. Sem esses GRANTs, queries cross-schema falham com `ORA-01031: insufficient privileges`.

---

## Resumo Consolidado de Erros e Correções

| # | Arquivo | Tipo de Erro | Severidade | Impacto sem correção |
|---|---------|-------------|------------|----------------------|
| 1 | `2-deleteclumns.sql` | Typo no nome | Baixa | Dificuldade de rastreabilidade |
| 2 | `4-comletethevalues.sql` | Typo no nome | Baixa | Dificuldade de rastreabilidade |
| 3 | `3-checknulldata.sql` | `AUTHID CURRENT_USER` ausente em 3 funções | Alta | `ORA-00942` ao chamar funções cross-schema |
| 4 | `3-checknulldata.sql` | Terminadores `/` ausentes após funções PL/SQL | Média | Funções podem não compilar corretamente |
| 5 | `3-checknulldata.sql` | 3 definições duplicadas de `fn_count_distinct` | Baixa | Ruído no código, risco de parse error |
| 6 | `4-comletethevalues.sql` | INSERT usado em vez de UPDATE para summersd | **Crítica** | Corrompe dados: cria registros falsos no summersd |
| 7 | `4-comletethevalues.sql` | 'UK' ausente no INSERT de countriessd | Alta | country permanece NULL para registros com code='UK' |
| 8 | `5-questions.sql` | Sem queries implementadas | Alta | Nenhuma pergunta de negócio respondida |
| 9 | `GRANT_USERS.sql` | Falta ponto-e-vírgula nos GRANT | Média | `ORA-00911` ou statements não executados |
| 10 | `GRANT_USERS.sql` | Falta GRANT cross-schema | Média | `ORA-01031` em queries entre schemas |
