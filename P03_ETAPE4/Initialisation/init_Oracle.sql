-- Init_psql.sql (PostgreSQL) : script principal, supprime puis recrée tout le projet P03 en appelant les autres fichiers.
 
SET NAMES 'utf8';
 
-- 1. Nettoyage : suppression des triggers, fonctions, procédures, vues et tables
\i P03_ETAPE4/Nettoyage/nettoyage_psql.sql
 
-- 2. Tables
\i Creation/creation_Psql.sql
 
-- 3. Insertion
\i Insertion/Insertion_Psql.sql
 
-- 4. Vues
\i P03_ETAPE4/Vues/vues_psql.sql
 
-- 5. Fonctions et procédures
\i P03_ETAPE4/Fonction_Procedure/plsql_psql.sql
 
-- 6. Triggers (après les données, pour que P03_Journal_Joueuse démarre vide)
\i P03_ETAPE4/Triggers/triggers_psql.sql
 