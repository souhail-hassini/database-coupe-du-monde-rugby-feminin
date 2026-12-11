-- Init_Oracle.sql (Oracle) : script principal, supprime puis recrée tout le projet P03 en appelant les autres fichiers.

SET ECHO ON
SET DEFINE OFF
WHENEVER SQLERROR CONTINUE

-- 1. Nettoyage : suppression des triggers, fonctions, procédures, types, vues et tables
@P03_ETAPE4/Nettoyage/nettoyage_Oracle.sql

-- 2. Tables
@Creation/creation_Oracle.sql

-- 3. Insertion
@Insertion/Insertion_Oracle.sql

-- 4. Vues
@P03_ETAPE4/Vues/vues_Oracle.sql

-- 5. Fonctions et procédures
@P03_ETAPE4/Fonction_Procedure/plsql_Oracle.sql

-- 6. Triggers (après les données, pour que P03_Journal_Joueuse démarre vide)
@P03_ETAPE4/Triggers/triggers_Oracle.sql

COMMIT;