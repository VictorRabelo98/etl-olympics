/*
=============================================================
  GRANT_USERS - PERMISSÕES DE USUÁRIOS
  Projeto: ETL Olympics
  Execute como: SYSDBA (/ as sysdba)
  Objetivo: Criar e configurar permissões dos usuários do projeto
=============================================================

  CONTEXTO:
  Usuários C## são Common Users no Oracle Container Database (CDB).
  DBA role concede acesso administrativo completo.
  UNLIMITED TABLESPACE permite criar tabelas sem restrição de espaço.

  ATENÇÃO: Em ambientes de produção, substitua DBA por roles
  específicas (CONNECT, RESOURCE) com menor privilégio.
=============================================================
*/

-- Schema principal do projeto
GRANT DBA TO C##VICPROJECT07;
GRANT UNLIMITED TABLESPACE TO C##VICPROJECT07;

-- Schema auxiliar (versão 1 dos scripts)
GRANT DBA TO C##VICPROJECT70;
GRANT UNLIMITED TABLESPACE TO C##VICPROJECT70;

-- Permitir que VICPROJECT07 leia a tabela de países do schema VICPROJECT70
GRANT SELECT ON "C##VICPROJECT70"."countriessd" TO C##VICPROJECT07;

-- Permitir que VICPROJECT70 leia a tabela de países do schema VICPROJECT07
GRANT SELECT ON "C##VICPROJECT07"."countriessd" TO C##VICPROJECT70;
