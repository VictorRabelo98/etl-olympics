/*
=============================================================
  SCRIPT 2 - REMOÇÃO DE COLUNAS REDUNDANTES
  Projeto: ETL Olympics
  Schema: C##VICPROJECT07
  Objetivo: Remover colunas sem valor analítico antes do ETL
=============================================================

  DECISÕES:
  - column1:        índice sequencial gerado no export CSV, substituído
                    pelo ROWID nativo do Oracle
  - population:     ausente para 18+ países históricos; não é requerida
                    pelas perguntas de negócio definidas
  - gdp per capita: mesmo motivo que population

  ORDEM: execute DROP COLUMN antes de qualquer UPDATE/INSERT
=============================================================
*/


-- ============================================================
-- countriessd: remover column1, population, gdp per capita
-- ============================================================

ALTER TABLE "C##VICPROJECT07"."countriessd" DROP COLUMN "column1";
ALTER TABLE "C##VICPROJECT07"."countriessd" DROP COLUMN "population";
ALTER TABLE "C##VICPROJECT07"."countriessd" DROP COLUMN "gdp per capita";


-- ============================================================
-- summersd: remover apenas column1
-- ============================================================

ALTER TABLE "C##VICPROJECT07"."summersd" DROP COLUMN "column1";


-- ============================================================
-- wintersd: remover apenas column1
-- ============================================================

ALTER TABLE "C##VICPROJECT07"."wintersd" DROP COLUMN "column1";


-- ============================================================
-- Verificação pós-exclusão
-- ============================================================

SELECT column_name
FROM all_tab_columns
WHERE owner = 'C##VICPROJECT07'
  AND table_name IN ('COUNTRIESSD', 'SUMMERSD', 'WINTERSD')
ORDER BY table_name, column_id;
