-- Init_Oracle.sql : script principal
SET ECHO ON
WHENEVER SQLERROR CONTINUE

-- 1. Suppression des anciens objets + séquences + tables
@@Creation/creation_Oracle.sql;

-- 2. Vues
@@Vues/vues_Oracle.sql;

-- 3 triggers
@@Triggers/triggers_Oracle.sql

-- 4 fonction et procedure
@@Fonction_Procedure/plsql_Oracle.sql

-- 5. Données
@@Insertion/Insertion_Oracle.sql;


COMMIT;