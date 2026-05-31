/*
=============================================================
  SCRIPT 3 - DIAGNÓSTICO DE QUALIDADE DE DADOS (NULL ANALYSIS)
  Projeto: ETL Olympics
  Schema: C##VICPROJECT07
  Objetivo: Profiling completo de cada coluna em todas as tabelas
=============================================================
*/


-- ============================================================
-- FUNÇÕES DE PROFILING (criar antes de executar as queries)
-- Todas as funções usam AUTHID CURRENT_USER para permitir
-- acesso a tabelas de outros schemas via SQL dinâmico.
-- ============================================================

CREATE OR REPLACE FUNCTION fn_count_distinct (
    p_table  IN VARCHAR2,
    p_column IN VARCHAR2
)
RETURN NUMBER
AUTHID CURRENT_USER
IS
    v_result NUMBER;
    v_sql    VARCHAR2(4000);
BEGIN
    v_sql := 'SELECT COUNT(DISTINCT ' || p_column ||
             ') FROM ' || p_table;
    EXECUTE IMMEDIATE v_sql INTO v_result;
    RETURN v_result;
END fn_count_distinct;
/


CREATE OR REPLACE FUNCTION fn_count_total (
    p_table  IN VARCHAR2,
    p_column IN VARCHAR2
)
RETURN NUMBER
AUTHID CURRENT_USER
IS
    v_result NUMBER;
    v_sql    VARCHAR2(4000);
BEGIN
    v_sql := 'SELECT COUNT(' || p_column ||
             ') FROM ' || p_table;
    EXECUTE IMMEDIATE v_sql INTO v_result;
    RETURN v_result;
END fn_count_total;
/


CREATE OR REPLACE FUNCTION fn_count_repeated (
    p_table  IN VARCHAR2,
    p_column IN VARCHAR2
)
RETURN NUMBER
AUTHID CURRENT_USER
IS
    v_result NUMBER;
    v_sql    VARCHAR2(4000);
BEGIN
    v_sql :=
        'SELECT COUNT(' || p_column || ') ' ||
        'FROM ' || p_table || ' t ' ||
        'WHERE ' || p_column || ' IN ( ' ||
        '   SELECT ' || p_column ||
        '   FROM ' || p_table ||
        '   GROUP BY ' || p_column ||
        '   HAVING COUNT(*) > 1 ' ||
        ')';
    EXECUTE IMMEDIATE v_sql INTO v_result;
    RETURN v_result;
END fn_count_repeated;
/


CREATE OR REPLACE FUNCTION fn_count_null (
    p_table  IN VARCHAR2,
    p_column IN VARCHAR2
)
RETURN NUMBER
AUTHID CURRENT_USER
IS
    v_result NUMBER;
    v_sql    VARCHAR2(4000);
BEGIN
    v_sql := 'SELECT COUNT(*) FROM ' || p_table ||
             ' WHERE ' || p_column || ' IS NULL';
    EXECUTE IMMEDIATE v_sql INTO v_result;
    RETURN v_result;
END fn_count_null;
/


-- ============================================================
-- TABELA: countriessd
-- Resultado esperado: 0 nulos, 0 duplicatas em todas as colunas
-- ============================================================

-- country
SELECT fn_count_distinct('"C##VICPROJECT07"."countriessd"', '"country"') AS distinct_country FROM dual;
-- esperado: 201

SELECT fn_count_total('"C##VICPROJECT07"."countriessd"', '"country"') AS total_country FROM dual;
-- esperado: 201

SELECT fn_count_repeated('"C##VICPROJECT07"."countriessd"', '"country"') AS repeated_country FROM dual;
-- esperado: 0

SELECT fn_count_null('"C##VICPROJECT07"."countriessd"', '"country"') AS null_country FROM dual;
-- esperado: 0


-- code
SELECT fn_count_distinct('"C##VICPROJECT07"."countriessd"', '"code"') AS distinct_code FROM dual;
-- esperado: 201

SELECT fn_count_total('"C##VICPROJECT07"."countriessd"', '"code"') AS total_code FROM dual;
-- esperado: 201

SELECT fn_count_repeated('"C##VICPROJECT07"."countriessd"', '"code"') AS repeated_code FROM dual;
-- esperado: 0

SELECT fn_count_null('"C##VICPROJECT07"."countriessd"', '"code"') AS null_code FROM dual;
-- esperado: 0


-- ============================================================
-- TABELA: summersd
-- Problemas conhecidos: 4 nulos em code, 5.423 nulos em country
-- ============================================================

-- year
SELECT fn_count_distinct('"C##VICPROJECT07"."summersd"', '"year"') AS distinct_year FROM dual;
-- esperado: 27

SELECT fn_count_null('"C##VICPROJECT07"."summersd"', '"year"') AS null_year FROM dual;
-- esperado: 0


-- city
SELECT fn_count_distinct('"C##VICPROJECT07"."summersd"', '"city"') AS distinct_city FROM dual;
-- esperado: 22

SELECT fn_count_null('"C##VICPROJECT07"."summersd"', '"city"') AS null_city FROM dual;
-- esperado: 0


-- sport
SELECT fn_count_distinct('"C##VICPROJECT07"."summersd"', '"sport"') AS distinct_sport FROM dual;
-- esperado: 43

SELECT fn_count_null('"C##VICPROJECT07"."summersd"', '"sport"') AS null_sport FROM dual;
-- esperado: 0


-- discipline
SELECT fn_count_distinct('"C##VICPROJECT07"."summersd"', '"discipline"') AS distinct_discipline FROM dual;
-- esperado: 67

SELECT fn_count_null('"C##VICPROJECT07"."summersd"', '"discipline"') AS null_discipline FROM dual;
-- esperado: 0


-- athlete
SELECT fn_count_distinct('"C##VICPROJECT07"."summersd"', '"athlete"') AS distinct_athlete FROM dual;
-- esperado: 22.759

SELECT fn_count_repeated('"C##VICPROJECT07"."summersd"', '"athlete"') AS repeated_athlete FROM dual;
-- esperado: 13.674 (atletas com múltiplas medalhas/edições - não são erros)

SELECT fn_count_null('"C##VICPROJECT07"."summersd"', '"athlete"') AS null_athlete FROM dual;
-- esperado: 0


-- code (PROBLEMA: 4 nulos)
SELECT fn_count_distinct('"C##VICPROJECT07"."summersd"', '"code"') AS distinct_code FROM dual;
-- esperado: 147

SELECT fn_count_null('"C##VICPROJECT07"."summersd"', '"code"') AS null_code FROM dual;
-- esperado: 4 >> REQUER TRATAMENTO no script 4

SELECT *
FROM "C##VICPROJECT07"."summersd" s
WHERE s."code" IS NULL;


-- gender
SELECT fn_count_distinct('"C##VICPROJECT07"."summersd"', '"gender"') AS distinct_gender FROM dual;
-- esperado: 2 (Men, Women)

SELECT fn_count_null('"C##VICPROJECT07"."summersd"', '"gender"') AS null_gender FROM dual;
-- esperado: 0


-- event
SELECT fn_count_distinct('"C##VICPROJECT07"."summersd"', '"event"') AS distinct_event FROM dual;
-- esperado: 666

SELECT fn_count_null('"C##VICPROJECT07"."summersd"', '"event"') AS null_event FROM dual;
-- esperado: 0


-- medal
SELECT fn_count_distinct('"C##VICPROJECT07"."summersd"', '"medal"') AS distinct_medal FROM dual;
-- esperado: 3 (Gold, Silver, Bronze)

SELECT fn_count_null('"C##VICPROJECT07"."summersd"', '"medal"') AS null_medal FROM dual;
-- esperado: 0


-- country (PROBLEMA: 5.423 nulos)
SELECT fn_count_null('"C##VICPROJECT07"."summersd"', '"country"') AS null_country FROM dual;
-- esperado: 5.423 >> REQUER TRATAMENTO no script 4

SELECT DISTINCT s."code"
FROM "C##VICPROJECT07"."summersd" s
WHERE s."country" IS NULL
ORDER BY s."code";
-- lista os 18 códigos históricos sem country


-- ============================================================
-- TABELA: wintersd
-- Resultado esperado: 0 nulos em todas as colunas
-- ============================================================

-- year
SELECT fn_count_distinct('"C##VICPROJECT07"."wintersd"', '"year"') AS distinct_year FROM dual;
-- esperado: 22

SELECT fn_count_null('"C##VICPROJECT07"."wintersd"', '"year"') AS null_year FROM dual;
-- esperado: 0


-- city
SELECT fn_count_distinct('"C##VICPROJECT07"."wintersd"', '"city"') AS distinct_city FROM dual;
-- esperado: 19

SELECT fn_count_null('"C##VICPROJECT07"."wintersd"', '"city"') AS null_city FROM dual;
-- esperado: 0


-- sport
SELECT fn_count_distinct('"C##VICPROJECT07"."wintersd"', '"sport"') AS distinct_sport FROM dual;
-- esperado: 7

SELECT fn_count_null('"C##VICPROJECT07"."wintersd"', '"sport"') AS null_sport FROM dual;
-- esperado: 0


-- discipline
SELECT fn_count_distinct('"C##VICPROJECT07"."wintersd"', '"discipline"') AS distinct_discipline FROM dual;
-- esperado: 15

SELECT fn_count_null('"C##VICPROJECT07"."wintersd"', '"discipline"') AS null_discipline FROM dual;
-- esperado: 0


-- athlete
SELECT fn_count_distinct('"C##VICPROJECT07"."wintersd"', '"athlete"') AS distinct_athlete FROM dual;
-- esperado: 3.761

SELECT fn_count_repeated('"C##VICPROJECT07"."wintersd"', '"athlete"') AS repeated_athlete FROM dual;
-- esperado: 3.136 (múltiplas medalhas/edições - não são erros)

SELECT fn_count_null('"C##VICPROJECT07"."wintersd"', '"athlete"') AS null_athlete FROM dual;
-- esperado: 0


-- code
SELECT fn_count_distinct('"C##VICPROJECT07"."wintersd"', '"code"') AS distinct_code FROM dual;
-- esperado: 59

SELECT fn_count_null('"C##VICPROJECT07"."wintersd"', '"code"') AS null_code FROM dual;
-- esperado: 0


-- gender
SELECT fn_count_distinct('"C##VICPROJECT07"."wintersd"', '"gender"') AS distinct_gender FROM dual;
-- esperado: 2

SELECT fn_count_null('"C##VICPROJECT07"."wintersd"', '"gender"') AS null_gender FROM dual;
-- esperado: 0


-- event
SELECT fn_count_distinct('"C##VICPROJECT07"."wintersd"', '"event"') AS distinct_event FROM dual;
-- esperado: 83

SELECT fn_count_null('"C##VICPROJECT07"."wintersd"', '"event"') AS null_event FROM dual;
-- esperado: 0


-- medal
SELECT fn_count_distinct('"C##VICPROJECT07"."wintersd"', '"medal"') AS distinct_medal FROM dual;
-- esperado: 3

SELECT fn_count_null('"C##VICPROJECT07"."wintersd"', '"medal"') AS null_medal FROM dual;
-- esperado: 0
