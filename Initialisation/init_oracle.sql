-- Init_Oracle.sql (Oracle) : script principal, supprime puis recrée tout le projet P03 en appelant les autres fichiers.

SET ECHO ON
SET DEFINE OFF
WHENEVER SQLERROR CONTINUE

-- 1. Nettoyage : suppression des triggers, fonctions, procédures, types, vues et tables
@Nettoyage/nettoyage_oracle.sql

-- 2. Tables
@Creation/creation_Oracle.sql

-- 3. Insertion
@Insertion/Insertion_Oracle.sql

-- 4. Vues
@Vues/vues_oracle.sql

-- 5. Fonctions et procédures
@Fonction_Procedure/plsql_oracle.sql

-- 6. Triggers (après les données, pour que P03_Journal_Joueuse démarre vide)
@Triggers/triggers_oracle.sql

COMMIT;