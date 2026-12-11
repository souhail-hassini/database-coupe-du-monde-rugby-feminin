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
-- Test reussit 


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
-- Test réussit 

-- 3-Fonction table
-- P03_Joueuses_Equipe : renvoie le nom, le prénom et le poste de toutes les joueuses d'une équipe.
-- Utile pour lister un effectif en l'interrogeant comme une table, à partir du seul nom de l'équipe.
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
-- Test reussit 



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
-- Test reussit 


