

SET NAMES 'utf8mb4';

-- ------------------------------------------------------------
-- 1. Suppression de tous les anciens objets (regroupée ici pour éviter
--    qu'un fichier ne supprime ce qu'un autre vient de créer)
-- ------------------------------------------------------------
DROP VIEW IF EXISTS P03_V_Classement_Edition;
DROP VIEW IF EXISTS P03_V_Resultat_Match;
DROP VIEW IF EXISTS P03_V_Score_Totale;


-- 2. Tables 
SOURCE Creation/Creation_Sql.sql;


-- 3. Vues
SOURCE Vues/vues_mysql.sql;


-- 4 insertion
SOURCE Insertion/Insertion_Sql.sql;