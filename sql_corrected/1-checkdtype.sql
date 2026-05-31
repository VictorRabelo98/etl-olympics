/*
=============================================================
  SCRIPT 1 - VERIFICAÇÃO DE TIPOS DE DADOS
  Projeto: ETL Olympics
  Schema: C##VICPROJECT07
  Objetivo: Documentar tipos e identificar colunas redundantes
=============================================================
*/

-- ============================================================
-- TABELA: countriessd
-- ============================================================
/*
  Estrutura original (pré-ETL):
    column1      NUMBER ou VARCHAR2  >> REMOVER: índice redundante
    country      VARCHAR2(50)        >> MANTER: expandir para VARCHAR2(100)
    code         VARCHAR2(50)        >> MANTER: chave de relacionamento
    population   NUMBER              >> REMOVER: dados ausentes para países históricos
    gdp per capita NUMBER            >> REMOVER: dados ausentes para países históricos

  Estrutura final (pós-ETL):
    country      VARCHAR2(100)       >> Aceita nomes históricos longos
    code         VARCHAR2(50)        >> Código IOC de 3 letras
*/

SELECT column_name, data_type, data_length
FROM all_tab_columns
WHERE table_name = 'COUNTRIESSD'
  AND owner = 'C##VICPROJECT07'
ORDER BY column_id;


-- ============================================================
-- TABELA: summersd
-- ============================================================
/*
  Estrutura original (pré-ETL):
    column1      NUMBER ou VARCHAR2  >> REMOVER: índice redundante
    year         NUMBER(38)          >> MANTER
    city         VARCHAR2(50)        >> MANTER
    sport        VARCHAR2(50)        >> MANTER
    discipline   VARCHAR2(50)        >> MANTER
    athlete      VARCHAR2(50)        >> MANTER
    code         VARCHAR2(50)        >> MANTER: FK para countriessd
    gender       VARCHAR2(50)        >> MANTER
    event        VARCHAR2(50)        >> MANTER
    medal        VARCHAR2(50)        >> MANTER
    country      VARCHAR2(50)        >> MANTER: campo desnormalizado para BI

  Estrutura final (pós-ETL):
    year, city, sport, discipline, athlete, code, gender, event, medal, country
*/

SELECT column_name, data_type, data_length
FROM all_tab_columns
WHERE table_name = 'SUMMERSD'
  AND owner = 'C##VICPROJECT07'
ORDER BY column_id;


-- ============================================================
-- TABELA: wintersd
-- ============================================================
/*
  Estrutura original (pré-ETL):
    column1      NUMBER ou VARCHAR2  >> REMOVER: índice redundante
    year         NUMBER(38)          >> MANTER
    city         VARCHAR2(50)        >> MANTER
    sport        VARCHAR2(50)        >> MANTER
    discipline   VARCHAR2(50)        >> MANTER
    athlete      VARCHAR2(50)        >> MANTER
    code         VARCHAR2(50)        >> MANTER: FK para countriessd
    gender       VARCHAR2(50)        >> MANTER
    event        VARCHAR2(50)        >> MANTER
    medal        VARCHAR2(50)        >> MANTER

  Estrutura final (pós-ETL): sem country (tabela já estava completa)
*/

SELECT column_name, data_type, data_length
FROM all_tab_columns
WHERE table_name = 'WINTERSD'
  AND owner = 'C##VICPROJECT07'
ORDER BY column_id;
