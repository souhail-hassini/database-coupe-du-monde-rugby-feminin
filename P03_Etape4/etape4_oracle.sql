-- POUR LES LIGNES VIDES DANS LE FICHIER 
   -- SET SQLBLANKLINES ON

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
--  Utile pour lire un classement sans faire les jointures avec les tables Edition et Equipe.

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

-- FONCTIONS ET PROCEDURES 

-- 1-procédure d'édition de données
-- P03_Ajouter_Joueuse : ajoute une joueuse dans une équipe à partir de son nom, de son prénom, de sa date de naissance, de son poste et du nom de son équipe.
-- Utile pour compléter l'effectif sans connaître l'identifiant de l'équipe : la procédure le retrouve à partir du nom.
-- Exceptions : équipe inconnue (exception alerteEquipe) ou poste invalide (contrainte CHECK), attrapées par WHEN OTHERS.

CREATE OR REPLACE PROCEDURE P03_Ajouter_Joueuse(p_nom IN VARCHAR2, p_prenom IN VARCHAR2, p_date_naissance IN DATE, p_poste IN VARCHAR2, p_nom_equipe IN VARCHAR2) IS
    v_nb NUMBER;
    v_id_equipe P03_Equipe.id_equipe%TYPE;
    v_id_joueuse P03_Joueuse.id_joueuse%TYPE;
    alerteEquipe EXCEPTION;
BEGIN
    SELECT COUNT(*) INTO v_nb
    FROM P03_Equipe
    WHERE nom_equipe = p_nom_equipe;

    IF (v_nb = 0) THEN
        RAISE alerteEquipe;
    END IF;

    SELECT id_equipe INTO v_id_equipe
    FROM P03_Equipe
    WHERE nom_equipe = p_nom_equipe;

    SELECT COALESCE(MAX(id_joueuse), 0) + 1 INTO v_id_joueuse
    FROM P03_Joueuse;

    INSERT INTO P03_Joueuse (id_joueuse, nom_joueuse, prenom_joueuse, date_naissance, poste, id_equipe)
    VALUES (v_id_joueuse, p_nom, p_prenom, p_date_naissance, p_poste, v_id_equipe);

    DBMS_OUTPUT.PUT_LINE('Joueuse ' || p_prenom || ' ' || p_nom || ' ajoutée à l''équipe ' || p_nom_equipe);
EXCEPTION
    WHEN alerteEquipe THEN
        DBMS_OUTPUT.PUT_LINE('Équipe inconnue : ' || p_nom_equipe);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur ' || SQLCODE || ' : ' || SQLERRM);
END;
/


-- Test : SET SERVEROUTPUT ON puis EXECUTE P03_Ajouter_Joueuse('Dupont', 'Marie', DATE '2000-05-12', 'ailier', 'France');

-- 2-fonction qui retourne une valeur simple
-- P03_Points_Equipe_Edition : retourne le total de points marqués par une équipe sur une édition, à partir de son nom et de l'année.
-- Utile pour obtenir le total d'une équipe sans connaître les identifiants (essai = 5 points, 4 en 1991, transformation = 2, pénalité = 3, drop = 3).
-- Exceptions : équipe inconnue (alerteEquipe), édition inconnue (alerteEdition), autres erreurs attrapées par WHEN OTHERS.

CREATE OR REPLACE FUNCTION P03_Points_Equipe_Edition(p_nom_equipe IN VARCHAR2, p_annee IN NUMBER)
RETURN NUMBER IS
    v_nb NUMBER;
    v_id_equipe P03_Equipe.id_equipe%TYPE;
    v_id_edition P03_Edition.id_edition%TYPE;
    v_valeur_essai NUMBER;
    v_points NUMBER;
    alerteEquipe EXCEPTION;
    alerteEdition EXCEPTION;
BEGIN
    SELECT COUNT(*) INTO v_nb
    FROM P03_Equipe
    WHERE nom_equipe = p_nom_equipe;

    IF (v_nb = 0) THEN
        RAISE alerteEquipe;
    END IF;

    SELECT COUNT(*) INTO v_nb
    FROM P03_Edition
    WHERE annee_edition = p_annee;

    IF (v_nb = 0) THEN
        RAISE alerteEdition;
    END IF;

    SELECT id_equipe INTO v_id_equipe
    FROM P03_Equipe
    WHERE nom_equipe = p_nom_equipe;

    SELECT id_edition INTO v_id_edition
    FROM P03_Edition
    WHERE annee_edition = p_annee;

    IF (p_annee < 1994) THEN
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
    WHEN alerteEquipe THEN
        RAISE_APPLICATION_ERROR(-20003, 'Équipe inconnue : ' || p_nom_equipe);
    WHEN alerteEdition THEN
        RAISE_APPLICATION_ERROR(-20004, 'Édition inconnue : ' || p_annee);
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20005, 'Erreur dans P03_Points_Equipe_Edition : ' || SQLERRM);
END;
/

-- Test : SELECT P03_Points_Equipe_Edition('France', 2022) FROM dual;

-- 3-fonction table
-- P03_Joueuses_Equipe : retourne le nom, le prénom et le poste de toutes les joueuses d'une équipe, à partir de son nom.
-- Utile pour consulter l'effectif d'une équipe sans connaître son identifiant ; la fonction s'utilise comme une table dans un FROM.
-- Exceptions : équipe inconnue (exception alerteEquipe) ou toute autre erreur, attrapées par WHEN OTHERS.


CREATE OR REPLACE TYPE P03_T_Joueuse AS OBJECT (
    nom_joueuse    VARCHAR2(100),
    prenom_joueuse VARCHAR2(100),
    poste          VARCHAR2(30)
);
/

CREATE OR REPLACE TYPE P03_T_Joueuse_Tab AS TABLE OF P03_T_joueuse;
/

CREATE OR REPLACE FUNCTION P03_Joueuses_Equipe(p_nom_equipe IN VARCHAR2)
RETURN P03_T_Joueuse_Tab PIPELINED
IS
    v_nb NUMBER;
    v_id_equipe P03_Equipe.id_equipe%TYPE;
    alerteEquipe EXCEPTION;
BEGIN
    SELECT COUNT(*) INTO v_nb
    FROM P03_Equipe
    WHERE nom_equipe = p_nom_equipe;

 IF (v_nb = 0) THEN
        RAISE alerteEquipe;
    END IF;

    SELECT id_equipe INTO v_id_equipe
    FROM P03_Equipe
    WHERE nom_equipe = p_nom_equipe;


    FOR r IN (SELECT nom_joueuse, prenom_joueuse, poste
              FROM P03_Joueuse
              WHERE id_equipe = v_id_equipe
              ORDER BY nom_joueuse)
    LOOP
        PIPE ROW (P03_T_Joueuse(r.nom_joueuse, r.prenom_joueuse, r.poste));
    END LOOP;

    RETURN;

EXCEPTION
    WHEN NO_DATA_NEEDED THEN
        RETURN;
    WHEN alerteEquipe THEN
        DBMS_OUTPUT.PUT_LINE( 'Équipe inconnue : ' || p_nom_equipe);
        RETURN;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE( 'Erreur dans P03_joueuses_equipe : ' || SQLCODE || ':' || SQLERRM);
        RETURN;
END;
/

-- Test : SET SERVEROUTPUT ON puis SELECT * FROM TABLE(P03_Joueuses_Equipe('France'));

-- 4- Procedure avec curseur paramétrique 
-- P03_Afficher_Titulaires_Finale : affiche, pour une édition donnée, les titulaires de chacune des deux équipes de la finale.
-- Utile pour consulter la composition des finalistes en donnant seulement l'année ; le curseur paramétrique c_titulaires est ouvert une fois par équipe, avec le match et l'équipe en paramètres.
-- Exceptions : édition sans finale (exception alerteFinale) ou toute autre erreur, attrapées par WHEN OTHERS.

CREATE OR REPLACE PROCEDURE P03_Afficher_Titulaires_Finale(p_annee IN NUMBER) IS
    v_nb NUMBER;
    v_id_match P03_Match.id_match%TYPE;
    alerteFinale EXCEPTION;
    CURSOR c_equipes(p_match NUMBER) IS
        SELECT DISTINCT Q.id_equipe, Q.nom_equipe
        FROM P03_Feuille_Match F
          INNER JOIN P03_Joueuse J ON J.id_joueuse = F.id_joueuse
          INNER JOIN P03_Equipe Q ON Q.id_equipe = J.id_equipe
        WHERE F.id_match = p_match
        ORDER BY Q.nom_equipe;
    CURSOR c_titulaires(p_match NUMBER, p_equipe NUMBER) IS
        SELECT J.nom_joueuse, J.prenom_joueuse, J.poste
        FROM P03_Feuille_Match F
          INNER JOIN P03_Joueuse J ON J.id_joueuse = F.id_joueuse
        WHERE F.id_match = p_match
          AND J.id_equipe = p_equipe
          AND F.titulaire = 1
        ORDER BY J.nom_joueuse;
    v_joueuse c_titulaires%ROWTYPE;
BEGIN
    SELECT COUNT(*) INTO v_nb
    FROM P03_Match M
      INNER JOIN P03_Edition E ON E.id_edition = M.id_edition
    WHERE E.annee_edition = p_annee
      AND M.phase_match = 'finale';

    IF (v_nb = 0) THEN
        RAISE alerteFinale;
    END IF;

    SELECT M.id_match INTO v_id_match
    FROM P03_Match M
      INNER JOIN P03_Edition E ON E.id_edition = M.id_edition
    WHERE E.annee_edition = p_annee
      AND M.phase_match = 'finale';

    FOR v_equipe IN c_equipes(v_id_match) LOOP
        DBMS_OUTPUT.PUT_LINE('Équipe : ' || v_equipe.nom_equipe);
        OPEN c_titulaires(v_id_match, v_equipe.id_equipe);
        LOOP
            FETCH c_titulaires INTO v_joueuse;
            EXIT WHEN (c_titulaires%NOTFOUND);
            DBMS_OUTPUT.PUT_LINE('  ' || v_joueuse.nom_joueuse || ' ' || v_joueuse.prenom_joueuse || ' (' || v_joueuse.poste || ')');
        END LOOP;
        CLOSE c_titulaires;
    END LOOP;
EXCEPTION
    WHEN alerteFinale THEN
        DBMS_OUTPUT.PUT_LINE('Aucune finale trouvée pour l''édition ' || p_annee);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur ' || SQLCODE || ' : ' || SQLERRM);
END;
/

-- Test : SET SERVEROUTPUT ON puis EXECUTE P03_Afficher_Titulaires_Finale(2022);


-- LES TRIGGERS

-- 1-trigger déclenché pour chaque ligne éditée
-- P03_Stat_Joueuse : table regroupant des informations calculables, le nombre de matchs joués et de titularisations de chaque joueuse.
-- Le trigger P03_Trg_Stat_Joueuse (AFTER ... FOR EACH ROW) la met à jour à chaque ligne ajoutée, modifiée ou supprimée dans P03_Feuille_Match.

CREATE TABLE P03_Stat_Joueuse (
    id_joueuse NUMBER PRIMARY KEY,
    nb_matchs NUMBER DEFAULT 0 NOT NULL,
    nb_titularisations NUMBER DEFAULT 0 NOT NULL,
    FOREIGN KEY (id_joueuse) REFERENCES P03_Joueuse(id_joueuse)
);

INSERT INTO P03_Stat_Joueuse (id_joueuse, nb_matchs, nb_titularisations)
SELECT id_joueuse, COUNT(*), SUM(titulaire)
FROM P03_Feuille_Match
GROUP BY id_joueuse;

CREATE OR REPLACE TRIGGER P03_Trg_Stat_Joueuse
AFTER INSERT OR UPDATE OR DELETE ON P03_Feuille_Match
FOR EACH ROW
DECLARE
    v_nb NUMBER;
BEGIN
    -- INSERTING ou UPDATING : la nouvelle ligne (:NEW) compte un match de plus pour la joueuse
    IF INSERTING OR UPDATING THEN
        SELECT COUNT(*) INTO v_nb FROM P03_Stat_Joueuse WHERE id_joueuse = :NEW.id_joueuse;
        IF v_nb = 0 THEN
            INSERT INTO P03_Stat_Joueuse VALUES (:NEW.id_joueuse, 1, :NEW.titulaire);
        ELSE
            UPDATE P03_Stat_Joueuse
            SET nb_matchs = nb_matchs + 1,
                nb_titularisations = nb_titularisations + :NEW.titulaire
            WHERE id_joueuse = :NEW.id_joueuse;
        END IF;
    END IF;

    -- DELETING ou UPDATING : l'ancienne ligne (:OLD) est retirée des statistiques
    IF DELETING OR UPDATING THEN
        UPDATE P03_Stat_Joueuse
        SET nb_matchs = nb_matchs - 1,
            nb_titularisations = nb_titularisations - :OLD.titulaire
        WHERE id_joueuse = :OLD.id_joueuse;
    END IF;
END;
/

-- Test : INSERT INTO P03_Feuille_Match VALUES (2, 1, 1); SELECT * FROM P03_Stat_Joueuse WHERE id_joueuse = 1;  -- 9 matchs -> 10 matchs, 6 -> 7 titularisations


-- 2-trigger apres toutes les modifications (une fois par instruction) 
-- P03_Trig_Journal_Joueuse : après un INSERT, un UPDATE ou un DELETE sur P03_Joueuse, ajoute une seule ligne dans P03_Journal_Joueuse, quel que soit le nombre de lignes modifiées  (pas de FOR EACH ROW).
-- Utile pour garder une trace de l'évolution de l'effectif : opération, date et nombre de joueuses après l'opération.

CREATE TABLE P03_Journal_Joueuse (

    id_journal NUMBER GENERATED BY DEFAULT AS IDENTITY  PRIMARY KEY,
    date_operation DATE DEFAULT SYSDATE NOT NULL, 
    operation VARCHAR2(10)  NOT NULL CHECK (operation IN ( 'INSERT', 'UPDATE', 'DELETE')),
    nb_joueuses NUMBER NOT NULL
);

CREATE OR REPLACE TRIGGER P03_Trig_Journal_Joueuse
AFTER INSERT OR  UPDATE OR DELETE ON P03_Joueuse
DECLARE
    v_nb NUMBER;
    v_operation VARCHAR2(10);
BEGIN
    SELECT  COUNT(*) INTO v_nb FROM P03_Joueuse;
    IF INSERTING THEN
        v_operation := 'INSERT';  
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSIF DELETING THEN
        v_operation := 'DELETE';
      END IF;
        INSERT INTO P03_Journal_Joueuse (operation, nb_joueuses) VALUES (v_operation, v_nb);
 END;
/

-- Test : SET SERVEROUTPUT ON puit EXECUTE P03_Ajouter_Joueuse('Dupont', 'Marie', DATE '2000-05-12',  'ailier', 'France');
-- SELECT * FROM P03_Journal_Joueuse;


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
--  Utile pour lire un classement sans faire les jointures avec les tables Edition et Equipe.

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

-- Nettoyage et import de la base de données

-- Suppression complète de la base P03 (Oracle)

-- triggers
DROP TRIGGER P03_Trg_Stat_Joueuse;
DROP TRIGGER P03_Trig_Journal_Joueuse;

-- procédures et fonctions
DROP PROCEDURE P03_Ajouter_Joueuse;
DROP FUNCTION P03_Points_Equipe_Edition;
DROP FUNCTION P03_Joueuses_Equipe;
DROP PROCEDURE P03_Afficher_Titulaires_Finale;

-- types de la fonction table (le type tableau avant le type objet)
DROP TYPE P03_T_Joueuse_Tab;
DROP TYPE P03_T_Joueuse;

-- vues
DROP VIEW P03_V_Resultat_Match;
DROP VIEW P03_V_Classement_Edition;
DROP VIEW P03_V_Score_Totale;

-- tables des triggers
DROP TABLE P03_Stat_Joueuse CASCADE CONSTRAINTS;
DROP TABLE P03_Journal_Joueuse CASCADE CONSTRAINTS;

-- tables de base
DROP TABLE P03_Feuille_Match CASCADE CONSTRAINTS;
DROP TABLE P03_Score CASCADE CONSTRAINTS;
DROP TABLE P03_Classement CASCADE CONSTRAINTS;
DROP TABLE P03_Match CASCADE CONSTRAINTS;
DROP TABLE P03_Joueuse CASCADE CONSTRAINTS;
DROP TABLE P03_Edition CASCADE CONSTRAINTS;
DROP TABLE P03_Equipe CASCADE CONSTRAINTS;
DROP TABLE P03_Stade CASCADE CONSTRAINTS;