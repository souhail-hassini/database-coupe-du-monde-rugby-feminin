-- POUR LS LIGNES VIDES DANS LE FICHIER 

SET SQLBLANKLINES ON
SET SERVEROUTPUT ON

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
-- Test réussit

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
-- Test réussit

-- 3-fonction table
-- P03_Joueuses_Equipe : renvoie le nom, le prénom et le poste de toutes les joueuses d'une équipe.
-- Utile pour lister un effectif en l'interrogeant comme une table, à partir du seul nom de l'équipe ; les types P03_T_Joueuse et P03_T_Joueuse_Tab décrivent les lignes renvoyées.
-- Exceptions : équipe inconnue (alerteEquipe) ou toute autre erreur, attrapées par WHEN OTHERS ; chaque gestionnaire se termine par RETURN.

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
        DBMS_OUTPUT.PUT_LINE( 'Equipe inconnue : ' || p_nom_equipe);
        RETURN;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE( 'Erreur dans P03_joueuses_equipe : ' || SQLCODE || ':' || SQLERRM);
        RETURN;
END;
/

-- Test : SELECT * FROM TABLE(P03_Joueuses_Equipe('France'));
-- Test réussit

-- 4 Procedure avec curseur paramétrique 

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
-- Test réussit
