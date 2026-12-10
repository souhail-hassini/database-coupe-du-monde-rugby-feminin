SET NAMES 'utf8';

-- ------------------------------------------------------------
-- 1. Suppression de tous les anciens objets (regroupée ici pour éviter
--    qu'un fichier ne supprime ce qu'un autre vient de créer)
-- ------------------------------------------------------------
DROP VIEW IF EXISTS P03_V_Classement_Edition;
DROP VIEW IF EXISTS P03_V_Resultat_Match;
DROP VIEW IF EXISTS P03_V_Score_Totale;


-- 2. Tables 
\i< Creation/creation_Psql.sql;


-- 3. Vues
\i Vues/vues_psql.sql;

--4 triger
\i Triggers/triggers_psql.sql

--5 fonction/procedure
\i Fonction_Procedure/plsql_psql.sql

-- 4 insertion
\i Insertion/Insertion_Psql.sql;