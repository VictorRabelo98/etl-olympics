/*
=============================================================
  SCRIPT 4 - COMPLETAR VALORES AUSENTES
  Projeto: ETL Olympics
  Schema: C##VICPROJECT07
  Objetivo: Resolver todos os NULLs identificados no script 3
=============================================================

  ORDEM DE EXECUÇÃO:
  1. Expandir coluna country em countriessd (VARCHAR2 100)
  2. Inserir países históricos em countriessd
  3. Corrigir 4 NULLs de code em summersd (SET code = 'UK')
  4. Preencher 5.423 NULLs de country em summersd via UPDATE+subquery
  5. Verificação final: confirmar 0 nulos

  EM CASO DE ERRO: execute ROLLBACK; antes de corrigir e reexecutar
=============================================================
*/


-- ============================================================
-- PASSO 1: Expandir tamanho da coluna country em countriessd
-- Necessário para nomes históricos como:
-- "Alemanha Ocidental (República Federal da Alemanha)" (>50 chars)
-- ============================================================

ALTER TABLE "C##VICPROJECT07"."countriessd"
    MODIFY "country" VARCHAR2(100);


-- ============================================================
-- PASSO 2: Inserir 19 países/organizações históricos
-- Esses códigos existiam nos dados de verão/inverno mas
-- não estavam na tabela de referência countriessd.
-- ============================================================

INSERT ALL
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('UK',  'Reino Unido')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('EUN', 'Equipe Unificada')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('ZZX', 'Participantes Olímpicos Independentes')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('BOH', 'Boêmia')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('ANZ', 'Australásia')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('RU1', 'Império Russo')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('TCH', 'Tchecoslováquia')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('YUG', 'Iugoslávia')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('ROU', 'Romênia')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('URS', 'União Soviética')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('FRG', 'Alemanha Ocidental (República Federal da Alemanha)')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('GDR', 'Alemanha Oriental (República Democrática Alemã)')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('EUA', 'Estados Unidos da América')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('BWI', 'Federação das Índias Ocidentais')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('SRB', 'Sérvia')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('IOP', 'Participantes Olímpicos Independentes')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('MNE', 'Montenegro')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('SGP', 'Singapura')
    INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('TTO', 'Trinidad e Tobago')
SELECT * FROM dual;

COMMIT;

-- Verificar: deve retornar 220 registros (201 originais + 19 históricos)
SELECT COUNT(*) AS total_countries FROM "C##VICPROJECT07"."countriessd";


-- ============================================================
-- PASSO 3: Corrigir 4 NULLs de code em summersd
-- Análise: os 4 registros são da cidade de Londres
-- → código correto é 'UK' (Reino Unido)
-- ============================================================

-- Verificar os registros antes
SELECT *
FROM "C##VICPROJECT07"."summersd"
WHERE "code" IS NULL;

UPDATE "C##VICPROJECT07"."summersd"
SET "code" = 'UK'
WHERE "code" IS NULL;

COMMIT;

-- Verificar: deve retornar 0
SELECT COUNT(*) AS null_codes
FROM "C##VICPROJECT07"."summersd"
WHERE "code" IS NULL;


-- ============================================================
-- PASSO 4: Preencher 5.423 NULLs de country em summersd
-- Estratégia: UPDATE com subquery fazendo JOIN com countriessd
-- IMPORTANTE: usar UPDATE, não INSERT
--   - INSERT criaria registros novos (errado)
--   - UPDATE preenche o campo no registro existente (correto)
-- ============================================================

-- Verificar distribuição dos nulos antes
SELECT s."code", COUNT(*) AS registros_afetados
FROM "C##VICPROJECT07"."summersd" s
WHERE s."country" IS NULL
GROUP BY s."code"
ORDER BY registros_afetados DESC;

-- Executar o UPDATE
UPDATE "C##VICPROJECT07"."summersd" s
SET s."country" = (
    SELECT c."country"
    FROM "C##VICPROJECT07"."countriessd" c
    WHERE c."code" = s."code"
)
WHERE s."country" IS NULL
  AND s."code" IS NOT NULL;

COMMIT;

-- Verificar: deve retornar 0
SELECT COUNT(*) AS null_countries
FROM "C##VICPROJECT07"."summersd"
WHERE "country" IS NULL;


-- ============================================================
-- VERIFICAÇÃO FINAL: confirmar 0 nulos em todas as tabelas
-- ============================================================

SELECT
    'countriessd' AS tabela,
    SUM(CASE WHEN "country" IS NULL THEN 1 ELSE 0 END) AS null_country,
    SUM(CASE WHEN "code"    IS NULL THEN 1 ELSE 0 END) AS null_code,
    COUNT(*) AS total
FROM "C##VICPROJECT07"."countriessd"

UNION ALL

SELECT
    'summersd' AS tabela,
    SUM(CASE WHEN "country" IS NULL THEN 1 ELSE 0 END) AS null_country,
    SUM(CASE WHEN "code"    IS NULL THEN 1 ELSE 0 END) AS null_code,
    COUNT(*) AS total
FROM "C##VICPROJECT07"."summersd"

UNION ALL

SELECT
    'wintersd' AS tabela,
    NULL AS null_country,
    SUM(CASE WHEN "code" IS NULL THEN 1 ELSE 0 END) AS null_code,
    COUNT(*) AS total
FROM "C##VICPROJECT07"."wintersd";

-- Resultado esperado: 0 nulos em todos os campos e tabelas
