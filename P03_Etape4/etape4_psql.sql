-- LES VUES

-- P03_V_Score_Totale : donne le score total de chaque équipe dans chaque match, selon le barème de l'édition (essai à 4 points en 1991, 5 ensuite).
-- Utile pour obtenir un score sans refaire le calcul ni les jointures ; la vue sert de base à P03_V_Resultat_Match.

CREATE VIEW P03_V_Score_Totale AS
SELECT s.id_match, s.id_equipe, s.essais, s.transformations, s.penalites, s.drops,
       CASE WHEN e.annee_edition < 1992 THEN 4 ELSE 5 END * s.essais
       + 2 * s.transformations + 3 * s.penalites + 3 * s.drops AS score
FROM P03_Score s
JOIN P03_Match   m ON m.id_match   = s.id_match
JOIN P03_Edition e ON e.id_edition = m.id_edition;


-- P03_V_Resultat_Match : donne, pour chaque match, l'édition, la date, la phase, le stade, les deux équipes avec leurs points et le vainqueur.
-- Utile pour lire un résultat sur une seule ligne, sans refaire les six jointures et sans connaître le calcul des points ; le vainqueur est calculé, et vaut NULL en cas d'égalité.

CREATE VIEW P03_V_Resultat_Match AS
SELECT M.id_match, E.annee_edition, M.date_match, M.phase_match,
       S.nom_stade, S.ville_stade,
       Q1.nom_equipe AS equipe_1, V1.score AS points_equipe_1,
       Q2.nom_equipe AS equipe_2, V2.score AS points_equipe_2,
       CASE WHEN V1.score > V2.score THEN Q1.nom_equipe
            WHEN V1.score < V2.score THEN Q2.nom_equipe
            ELSE NULL END AS vainqueur
FROM P03_V_Score_Totale V1
  INNER JOIN P03_V_Score_Totale V2 ON V2.id_match = V1.id_match AND V1.id_equipe < V2.id_equipe
  INNER JOIN P03_Match M ON M.id_match = V1.id_match
  INNER JOIN P03_Edition E ON E.id_edition = M.id_edition
  INNER JOIN P03_Stade S ON S.id_stade = M.id_stade
  INNER JOIN P03_Equipe Q1 ON Q1.id_equipe = V1.id_equipe
  INNER JOIN P03_Equipe Q2 ON Q2.id_equipe = V2.id_equipe;


-- P03_V_Classement_Edition : donne, pour chaque édition, le classement de chaque équipe (poule, points, position en poule, position générale) avec le nom de l'équipe, l'année et le pays hôte.
-- Utile pour lire un classement sans faire les jointures avec les tables Edition et Equipe.

CREATE VIEW P03_V_Classement_Edition AS
SELECT ed.annee_edition,
       ed.pays_hote,
       c.lettre_poule,
       eq.nom_equipe,
       c.pts_poule,
       c.pos_poule,
       c.pos_generale
FROM P03_Classement c
JOIN P03_Edition ed ON ed.id_edition = c.id_edition
JOIN P03_Equipe  eq ON eq.id_equipe  = c.id_equipe;

-- Test : SELECT * FROM P03_V_Classement_Edition;

-- LES FONCTIONS ET LES PROCEDURES 
 
-- 1-procédure d'édition de données
-- P03_Ajouter_Joueuse : ajoute une joueuse dans une équipe à partir de son nom, de son prénom, de sa date de naissance, de son poste et du nom de son équipe.
-- Utile pour compléter l'effectif sans connaître l'identifiant de l'équipe : la procédure le retrouve à partir du nom.
-- Exceptions : équipe inconnue (erreur levée avec RAISE EXCEPTION) ou poste invalide (contrainte CHECK), attrapées par WHEN OTHERS.

CREATE OR REPLACE PROCEDURE P03_Ajouter_Joueuse(p_nom VARCHAR, p_prenom VARCHAR, p_date_naissance DATE, p_poste VARCHAR, p_nom_equipe VARCHAR) AS $$
DECLARE
    v_nb INTEGER;
    v_id_equipe INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_nb
    FROM P03_Equipe
    WHERE nom_equipe = p_nom_equipe;

    IF v_nb = 0 THEN
        RAISE EXCEPTION 'Équipe inconnue : %', p_nom_equipe;
    END IF;

    SELECT id_equipe INTO v_id_equipe
    FROM P03_Equipe
    WHERE nom_equipe = p_nom_equipe;

    INSERT INTO P03_Joueuse (nom_joueuse, prenom_joueuse, date_naissance, poste, id_equipe)
    VALUES (p_nom, p_prenom, p_date_naissance, p_poste, v_id_equipe);

    RAISE NOTICE 'Joueuse % % ajoutée à l''équipe %', p_prenom, p_nom, p_nom_equipe;
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Erreur : %', SQLERRM;
END;
$$ LANGUAGE plpgsql;

-- Test : CALL P03_Ajouter_Joueuse('Dupont', 'Marie', '2000-05-12', 'ailier', 'France');

-- 2-fonction qui retourne une valeur simple
-- P03_Points_Equipe_Edition : retourne le total de points marqués par une équipe sur une édition, à partir de son nom et de l'année.
-- Utile pour obtenir le total d'une équipe sans connaître les identifiants (essai = 5 points, 4 en 1991, transformation = 2, pénalité = 3, drop = 3).
-- Exceptions : équipe inconnue ou édition inconnue (RAISE EXCEPTION), autres erreurs attrapées par WHEN OTHERS.

CREATE OR REPLACE FUNCTION P03_Points_Equipe_Edition(p_nom_equipe VARCHAR, p_annee INTEGER)
RETURNS INTEGER
LANGUAGE plpgsql AS $$
DECLARE
    v_nb INTEGER;
    v_id_equipe INTEGER;
    v_id_edition INTEGER;
    v_valeur_essai INTEGER;
    v_points INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_nb
    FROM P03_Equipe
    WHERE nom_equipe = p_nom_equipe;

    IF v_nb = 0 THEN
        RAISE EXCEPTION 'Équipe inconnue : %', p_nom_equipe;
    END IF;

    SELECT COUNT(*) INTO v_nb
    FROM P03_Edition
    WHERE annee_edition = p_annee;

    IF v_nb = 0 THEN
        RAISE EXCEPTION 'Édition inconnue : %', p_annee;
    END IF;

    SELECT id_equipe INTO v_id_equipe
    FROM P03_Equipe
    WHERE nom_equipe = p_nom_equipe;

    SELECT id_edition INTO v_id_edition
    FROM P03_Edition
    WHERE annee_edition = p_annee;

    IF p_annee < 1994 THEN
        v_valeur_essai := 4;
    ELSE
        v_valeur_essai := 5;
    END IF;

    SELECT COALESCE(SUM(S.essais * v_valeur_essai + S.transformations * 2 + S.penalites * 3 + S.drops * 3), 0)
    INTO v_points
    FROM P03_Score S
      INNER JOIN P03_Match M ON M.id_match = S.id_match
    WHERE S.id_equipe = v_id_equipe
      AND M.id_edition = v_id_edition;

    RETURN v_points;
EXCEPTION
    WHEN raise_exception THEN
        RAISE;
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Erreur dans P03_Points_Equipe_Edition : %', SQLERRM;
END;
$$;

-- Test : SELECT P03_Points_Equipe_Edition('France', 2022);

-- 3-fonction table
-- P03_Joueuses_Equipe : retourne le nom, le prénom et le poste de toutes les joueuses d'une équipe, à partir de son nom.
-- Utile pour consulter l'effectif d'une équipe sans connaître son identifiant ; la fonction s'utilise comme une table dans un FROM.
-- Exceptions : équipe inconnue (erreur levée avec RAISE EXCEPTION) ou toute autre erreur, attrapées par WHEN OTHERS.

CREATE OR REPLACE FUNCTION P03_Joueuses_Equipe(p_nom_equipe VARCHAR)
RETURNS TABLE (nom_joueuse VARCHAR, prenom_joueuse VARCHAR, poste VARCHAR) AS $$
DECLARE
    v_nb INTEGER; 
    v_id_equipe INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_nb
    FROM P03_Equipe 
    WHERE nom_equipe = p_nom_equipe;

     IF v_nb = 0 THEN
        RAISE EXCEPTION 'Équipe inconnue : %', p_nom_equipe;
    END IF;

    SELECT E.id_equipe INTO v_id_equipe
    FROM P03_Equipe E
    WHERE E.nom_equipe = p_nom_equipe;

    RETURN QUERY

    SELECT j.nom_joueuse , j.prenom_joueuse , j.poste
    FROM P03_Joueuse J
    WHERE J.id_equipe = v_id_equipe
    ORDER BY J.nom_joueuse;

EXCEPTION   

    WHEN OTHERS THEN
        RAISE EXCEPTION 'Erreur dans P03_Joueuses_Equipe : %', SQLERRM;
END;
$$ LANGUAGE plpgsql;

-- Test : SELECT * FROM P03_Joueuses_Equipe('France');


-- 4-procédure avec curseur paramétrique
-- P03_Afficher_Titulaires_Finale : affiche, pour une édition donnée, les titulaires de chacune des deux équipes de la finale.
-- Utile pour consulter la composition des finalistes en donnant seulement l'année ; le curseur paramétrique c_titulaires est ouvert une fois par équipe, avec le match et l'équipe en paramètres.
-- Exceptions : édition sans finale (erreur levée avec RAISE EXCEPTION) ou toute autre erreur, attrapées par WHEN OTHERS.

CREATE OR REPLACE PROCEDURE P03_Afficher_Titulaires_Finale(p_annee INTEGER) AS $$
DECLARE
    v_nb INTEGER;
    v_id_match INTEGER; 
    v_equipe RECORD;
    v_joueuse RECORD;
    c_titulaires CURSOR (p_match INTEGER, p_equipe INTEGER) IS
         SELECT J.nom_joueuse, J.prenom_joueuse, J.poste
        FROM P03_Feuille_Match F
          INNER JOIN P03_Joueuse J ON J.id_joueuse = F.id_joueuse
        WHERE F.id_match = p_match
           AND J.id_equipe = p_equipe 
           AND F.titulaire = 1 
        ORDER BY J.nom_joueuse; 
BEGIN
    SELECT COUNT(*) INTO v_nb
     FROM P03_Match M
       INNER JOIN P03_Edition E ON E.id_edition = M.id_edition
    WHERE E.annee_edition = p_annee 
     AND M.phase_match = 'finale'; 

    IF v_nb = 0 THEN
        RAISE EXCEPTION 'Aucune finale trouvée pour l''édition %', p_annee;
    END IF;

    SELECT M.id_match INTO v_id_match 
     FROM P03_Match M 
      INNER JOIN P03_Edition E ON E.id_edition = M.id_edition
    WHERE E.annee_edition = p_annee
       AND M.phase_match = 'finale';

    FOR v_equipe IN SELECT DISTINCT Q.id_equipe, Q.nom_equipe
                    FROM P03_Feuille_Match F
                       INNER JOIN P03_Joueuse J ON J.id_joueuse = F.id_joueuse
                       INNER JOIN P03_Equipe Q ON Q.id_equipe = J.id_equipe
                    WHERE F.id_match = v_id_match
                       ORDER BY Q.nom_equipe LOOP
        RAISE NOTICE 'Équipe : %', v_equipe.nom_equipe;
        OPEN  c_titulaires(v_id_match, v_equipe.id_equipe);
        LOOP
            FETCH c_titulaires INTO v_joueuse;
            EXIT  WHEN NOT FOUND;
            RAISE NOTICE '  % % (%)', v_joueuse.nom_joueuse, v_joueuse.prenom_joueuse, v_joueuse.poste;
        END LOOP;
        CLOSE c_titulaires;
    END LOOP;
EXCEPTION
    WHEN OTHERS  THEN 
        RAISE NOTICE 'Erreur : %', SQLERRM;
END;
$$ LANGUAGE plpgsql;

-- Test : CALL P03_Afficher_Titulaires_Finale(2022);


-- LES TRIGGERS 

-- 1-trigger déclenché pour chaque ligne éditée
-- P03_Stat_Joueuse : table regroupant des informations calculables, le nombre de matchs joués et de titularisations de chaque joueuse.
-- Le trigger P03_Trg_Stat_Joueuse (AFTER ... FOR EACH ROW) la met à jour à chaque ligne ajoutée, modifiée ou supprimée dans P03_Feuille_Match.

CREATE TABLE P03_Stat_Joueuse (
    id_joueuse INTEGER PRIMARY KEY,
    nb_matchs INTEGER NOT NULL DEFAULT 0,
    nb_titularisations INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY (id_joueuse) REFERENCES P03_Joueuse(id_joueuse)
);

-- Remplissage initial à partir des feuilles de match déjà présentes
INSERT INTO P03_Stat_Joueuse (id_joueuse, nb_matchs, nb_titularisations)
SELECT id_joueuse, COUNT(*), SUM(titulaire)
FROM P03_Feuille_Match
GROUP BY id_joueuse;

-- Étape 1 : fonction de type trigger (sans paramètre), qui utilise les variables automatiques NEW, OLD et TG_OP
CREATE OR REPLACE FUNCTION P03_Fn_Stat_Joueuse() RETURNS trigger AS $$
DECLARE
    v_nb INTEGER;
BEGIN
    -- INSERT ou UPDATE : la nouvelle ligne (NEW) compte un match de plus pour la joueuse
    IF (TG_OP = 'INSERT' OR TG_OP = 'UPDATE') THEN
        SELECT COUNT(*) INTO v_nb FROM P03_Stat_Joueuse WHERE id_joueuse = NEW.id_joueuse;
        IF v_nb = 0 THEN
            INSERT INTO P03_Stat_Joueuse VALUES (NEW.id_joueuse, 1, NEW.titulaire);
        ELSE
            UPDATE P03_Stat_Joueuse
            SET nb_matchs = nb_matchs + 1,
                nb_titularisations = nb_titularisations + NEW.titulaire
            WHERE id_joueuse = NEW.id_joueuse;
        END IF;
    END IF;

    -- DELETE ou UPDATE : l'ancienne ligne (OLD) est retirée des statistiques
    IF (TG_OP = 'DELETE' OR TG_OP = 'UPDATE') THEN
        UPDATE P03_Stat_Joueuse
        SET nb_matchs = nb_matchs - 1,
            nb_titularisations = nb_titularisations - OLD.titulaire
        WHERE id_joueuse = OLD.id_joueuse;
    END IF;

    RETURN NULL;   -- trigger AFTER : la valeur retournée est ignorée
END $$ LANGUAGE plpgsql;

-- Étape 2 : déclencheur, exécuté après chaque ligne insérée, modifiée ou supprimée
CREATE TRIGGER P03_Trg_Stat_Joueuse
    AFTER INSERT OR UPDATE OR DELETE ON P03_Feuille_Match FOR EACH ROW
    EXECUTE PROCEDURE P03_Fn_Stat_Joueuse();

-- Test : INSERT INTO P03_Feuille_Match VALUES (2, 1, 1); SELECT * FROM P03_Stat_Joueuse WHERE id_joueuse = 1;  -- 9 matchs -> 10 matchs, 6 -> 7 titularisations

-- 2-trigger après toutes les modifications (une fois par instruction)
-- P03_Trig_Journal_Joueuse : après un INSERT, un UPDATE ou un DELETE sur P03_Joueuse, ajoute une seule ligne dans P03_Journal_Joueuse, quel que soit le nombre de lignes modifiées.
-- Utile pour garder une trace de l'évolution de l'effectif : opération, date et nombre de joueuses après l'opération.

CREATE TABLE P03_Journal_Joueuse (
    id_journal SERIAL PRIMARY KEY,
    date_operation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    operation VARCHAR(10) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    nb_joueuses INTEGER NOT NULL
);

CREATE OR REPLACE FUNCTION P03_Journaliser_Joueuse() RETURNS trigger AS $$
DECLARE
    v_nb INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_nb FROM P03_Joueuse;
    INSERT INTO P03_Journal_Joueuse (operation, nb_joueuses) VALUES (TG_OP, v_nb);
    RETURN NEW;
END $$ LANGUAGE plpgsql;

CREATE TRIGGER P03_Trig_Journal_Joueuse
    AFTER INSERT OR UPDATE OR DELETE ON P03_Joueuse FOR EACH STATEMENT
    EXECUTE PROCEDURE P03_Journaliser_Joueuse();

-- Test : CALL P03_Ajouter_Joueuse('Dupont', 'Marie', '2000-05-12', 'ailier', 'France');
-- SELECT * FROM P03_Journal_Joueuse;

-- Nettoyage et import de la base de données

-- Suppression complète de la base P03 (PostgreSQL)

-- triggers
DROP TRIGGER IF EXISTS P03_Trg_Stat_Joueuse ON P03_Feuille_Match;
DROP TRIGGER IF EXISTS P03_Trig_Journal_Joueuse ON P03_Joueuse;

-- fonctions et procédures
DROP FUNCTION IF EXISTS P03_Fn_Stat_Joueuse;
DROP FUNCTION IF EXISTS P03_Journaliser_Joueuse;
DROP PROCEDURE IF EXISTS P03_Ajouter_Joueuse;
DROP FUNCTION IF EXISTS P03_Points_Equipe_Edition;
DROP FUNCTION IF EXISTS P03_Joueuses_Equipe;
DROP PROCEDURE IF EXISTS P03_Afficher_Titulaires_Finale;

-- vues
DROP VIEW IF EXISTS P03_V_Resultat_Match;
DROP VIEW IF EXISTS P03_V_Classement_Edition;
DROP VIEW IF EXISTS P03_V_Score_Totale;

-- tables des triggers
DROP TABLE IF EXISTS P03_Stat_Joueuse CASCADE;
DROP TABLE IF EXISTS P03_Journal_Joueuse CASCADE;

-- tables de base
DROP TABLE IF EXISTS P03_Feuille_Match CASCADE;
DROP TABLE IF EXISTS P03_Score CASCADE;
DROP TABLE IF EXISTS P03_Classement CASCADE;
DROP TABLE IF EXISTS P03_Match CASCADE;
DROP TABLE IF EXISTS P03_Joueuse CASCADE;
DROP TABLE IF EXISTS P03_Edition CASCADE;
DROP TABLE IF EXISTS P03_Equipe CASCADE;
DROP TABLE IF EXISTS P03_Stade CASCADE;