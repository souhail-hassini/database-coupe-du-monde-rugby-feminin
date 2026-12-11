-- Init_Oracle.sql : script principal d'initialisation (à exécuter avec SQL*Plus depuis le dossier Initialisation : sqlplus ... @Init_Oracle.sql)
SET ECHO ON
WHENEVER SQLERROR CONTINUE

-- 0. Suppression de tous les objets existants (tables, vues, types, fonctions, procédures, triggers)
@@../P03_ETAPE4/P03_Nettoyage_oracle.sql

-- 1. Tables
@@../Creation/creation_Oracle.sql

-- 2. Vues
@@../P03_ETAPE4/Vues/vues_Oracle.sql

-- 3. Fonctions et procédures
@@../P03_ETAPE4/Fonction_Procedure/plsql_Oracle.sql

-- 4. Triggers
@@../P03_ETAPE4/Triggers/triggers_Oracle.sql

-- 5. Données (les triggers remplissent P03_Stat_Joueuse et P03_Journal_Joueuse pendant l'import)
@@../Insertion/Insertion_Oracle.sql

COMMIT;