/*
=============================================================
  SCRIPT 5 - ANÁLISES DE NEGÓCIO
  Projeto: ETL Olympics
  Schema: C##VICPROJECT07
  Objetivo: Responder 12 perguntas de negócio sobre os dados olímpicos
=============================================================
*/


-- ============================================================
-- BLOCO 1: PAÍSES
-- ============================================================

-- Q1: Quantos países distintos participaram dos Jogos Olímpicos de Verão?
SELECT COUNT(DISTINCT s."code") AS total_paises_verao
FROM "C##VICPROJECT07"."summersd" s;


-- Q2: Top 5 países com mais medalhas totais no verão
SELECT
    c."country"          AS pais,
    s."code"             AS codigo,
    COUNT(*)             AS total_medalhas,
    SUM(CASE WHEN s."medal" = 'Gold'   THEN 1 ELSE 0 END) AS ouro,
    SUM(CASE WHEN s."medal" = 'Silver' THEN 1 ELSE 0 END) AS prata,
    SUM(CASE WHEN s."medal" = 'Bronze' THEN 1 ELSE 0 END) AS bronze
FROM "C##VICPROJECT07"."summersd" s
JOIN "C##VICPROJECT07"."countriessd" c ON c."code" = s."code"
GROUP BY c."country", s."code"
ORDER BY total_medalhas DESC
FETCH FIRST 5 ROWS ONLY;


-- Q3: Top 5 países com menos medalhas totais no verão (ao menos 1 medalha)
SELECT
    c."country"  AS pais,
    s."code"     AS codigo,
    COUNT(*)     AS total_medalhas
FROM "C##VICPROJECT07"."summersd" s
JOIN "C##VICPROJECT07"."countriessd" c ON c."code" = s."code"
GROUP BY c."country", s."code"
ORDER BY total_medalhas ASC
FETCH FIRST 5 ROWS ONLY;


-- Q4: Top 5 países com mais medalhas nos jogos de inverno
SELECT
    c."country"          AS pais,
    w."code"             AS codigo,
    COUNT(*)             AS total_medalhas,
    SUM(CASE WHEN w."medal" = 'Gold'   THEN 1 ELSE 0 END) AS ouro,
    SUM(CASE WHEN w."medal" = 'Silver' THEN 1 ELSE 0 END) AS prata,
    SUM(CASE WHEN w."medal" = 'Bronze' THEN 1 ELSE 0 END) AS bronze
FROM "C##VICPROJECT07"."wintersd" w
JOIN "C##VICPROJECT07"."countriessd" c ON c."code" = w."code"
GROUP BY c."country", w."code"
ORDER BY total_medalhas DESC
FETCH FIRST 5 ROWS ONLY;


-- Q11: Países que participaram do verão mas não do inverno
SELECT DISTINCT s."code", c."country"
FROM "C##VICPROJECT07"."summersd" s
JOIN "C##VICPROJECT07"."countriessd" c ON c."code" = s."code"
WHERE s."code" NOT IN (
    SELECT DISTINCT w."code"
    FROM "C##VICPROJECT07"."wintersd" w
)
ORDER BY c."country";


-- ============================================================
-- BLOCO 2: ATLETAS
-- ============================================================

-- Q5: Total de atletas (registros únicos) por ano - verão
SELECT
    s."year"             AS ano,
    COUNT(*)             AS total_registros,
    COUNT(DISTINCT s."athlete") AS atletas_unicos
FROM "C##VICPROJECT07"."summersd" s
GROUP BY s."year"
ORDER BY s."year";


-- Q6: Qual atleta participou mais vezes (mais registros no verão)?
SELECT
    s."athlete"    AS atleta,
    c."country"    AS pais,
    COUNT(DISTINCT s."year") AS edicoes_participadas,
    COUNT(*)                 AS total_registros
FROM "C##VICPROJECT07"."summersd" s
JOIN "C##VICPROJECT07"."countriessd" c ON c."code" = s."code"
GROUP BY s."athlete", c."country"
ORDER BY edicoes_participadas DESC
FETCH FIRST 10 ROWS ONLY;


-- Q7a: Atletas com mais medalhas totais (verão + inverno)
SELECT
    atleta,
    pais,
    total_medalhas,
    ouro,
    prata,
    bronze
FROM (
    SELECT
        s."athlete"  AS atleta,
        s."code"     AS pais,
        COUNT(*)     AS total_medalhas,
        SUM(CASE WHEN s."medal" = 'Gold'   THEN 1 ELSE 0 END) AS ouro,
        SUM(CASE WHEN s."medal" = 'Silver' THEN 1 ELSE 0 END) AS prata,
        SUM(CASE WHEN s."medal" = 'Bronze' THEN 1 ELSE 0 END) AS bronze
    FROM "C##VICPROJECT07"."summersd" s
    GROUP BY s."athlete", s."code"
    UNION ALL
    SELECT
        w."athlete"  AS atleta,
        w."code"     AS pais,
        COUNT(*)     AS total_medalhas,
        SUM(CASE WHEN w."medal" = 'Gold'   THEN 1 ELSE 0 END) AS ouro,
        SUM(CASE WHEN w."medal" = 'Silver' THEN 1 ELSE 0 END) AS prata,
        SUM(CASE WHEN w."medal" = 'Bronze' THEN 1 ELSE 0 END) AS bronze
    FROM "C##VICPROJECT07"."wintersd" w
    GROUP BY w."athlete", w."code"
)
ORDER BY total_medalhas DESC
FETCH FIRST 10 ROWS ONLY;


-- Q7b: Atletas com mais medalhas de ouro no verão
SELECT
    s."athlete"    AS atleta,
    s."code"       AS codigo_pais,
    COUNT(*)       AS total_ouro
FROM "C##VICPROJECT07"."summersd" s
WHERE s."medal" = 'Gold'
GROUP BY s."athlete", s."code"
ORDER BY total_ouro DESC
FETCH FIRST 10 ROWS ONLY;


-- Q8: Qual país teve mais atletas distintos no verão?
SELECT
    c."country"                  AS pais,
    s."code"                     AS codigo,
    COUNT(DISTINCT s."athlete")  AS atletas_distintos
FROM "C##VICPROJECT07"."summersd" s
JOIN "C##VICPROJECT07"."countriessd" c ON c."code" = s."code"
GROUP BY c."country", s."code"
ORDER BY atletas_distintos DESC
FETCH FIRST 10 ROWS ONLY;


-- ============================================================
-- BLOCO 3: ESPORTES
-- ============================================================

-- Q9: Esportes com mais medalhas totais no verão (por sport e discipline)
SELECT
    s."sport"        AS esporte,
    s."discipline"   AS disciplina,
    COUNT(*)         AS total_medalhas
FROM "C##VICPROJECT07"."summersd" s
GROUP BY s."sport", s."discipline"
ORDER BY total_medalhas DESC
FETCH FIRST 15 ROWS ONLY;


-- Q12: Evolução do número de esportes distintos por edição (verão)
SELECT
    s."year"                     AS ano,
    s."city"                     AS cidade,
    COUNT(DISTINCT s."sport")    AS qtd_esportes,
    COUNT(DISTINCT s."discipline") AS qtd_disciplinas,
    COUNT(DISTINCT s."event")    AS qtd_eventos
FROM "C##VICPROJECT07"."summersd" s
GROUP BY s."year", s."city"
ORDER BY s."year";


-- ============================================================
-- BLOCO 4: GÊNERO
-- ============================================================

-- Q10: Distribuição de medalhas por gênero ao longo do tempo (verão)
SELECT
    s."year"     AS ano,
    s."gender"   AS genero,
    COUNT(*)     AS total_medalhas,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY s."year"), 2) AS pct_do_ano
FROM "C##VICPROJECT07"."summersd" s
GROUP BY s."year", s."gender"
ORDER BY s."year", s."gender";


-- Participação feminina por esporte (verão)
SELECT
    s."sport"    AS esporte,
    SUM(CASE WHEN s."gender" = 'Women' THEN 1 ELSE 0 END) AS medalhas_femininas,
    SUM(CASE WHEN s."gender" = 'Men'   THEN 1 ELSE 0 END) AS medalhas_masculinas,
    COUNT(*)     AS total
FROM "C##VICPROJECT07"."summersd" s
GROUP BY s."sport"
ORDER BY medalhas_femininas DESC;
