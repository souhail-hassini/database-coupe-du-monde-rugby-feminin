-- 1-procédure
-- P03_Ajouter_Joueuse : ajoute une joueuse dans une équipe à partir de son nom, de son prénom, de sa date de naissance, de son poste et du nom de son équipe.
-- Utile pour compléter l'effectif sans connaître l'identifiant de l'équipe : la procédure le retrouve à partir du nom.
-- Exceptions : équipe inconnue (NO_DATA_FOUND), poste invalide (CHECK_VIOLATION), toute autre erreur (OTHERS).

CREATE OR REPLACE PROCEDURE P03_Ajouter_Joueuse(p_nom VARCHAR, p_prenom VARCHAR, p_date_naissance DATE, p_poste VARCHAR, p_nom_equipe VARCHAR) AS $$
DECLARE
    v_id_equipe INTEGER;
BEGIN
    SELECT id_equipe INTO STRICT v_id_equipe
    FROM P03_Equipe
    WHERE nom_equipe = p_nom_equipe;

    INSERT INTO P03_Joueuse (nom_joueuse, prenom_joueuse, date_naissance, poste, id_equipe)
    VALUES (p_nom, p_prenom, p_date_naissance, p_poste, v_id_equipe);

    RAISE NOTICE 'Joueuse % % ajoutée à l''équipe %', p_prenom, p_nom, p_nom_equipe;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE NOTICE 'Équipe inconnue : %', p_nom_equipe;
    WHEN CHECK_VIOLATION THEN
        RAISE NOTICE 'Poste invalide pour % % : %', p_prenom, p_nom, p_poste;
    WHEN OTHERS THEN
        RAISE NOTICE 'Erreur % : %', SQLSTATE, SQLERRM;
END;
$$ LANGUAGE plpgsql;

-- Test : CALL P03_Ajouter_Joueuse('Dupont', 'Marie', '2000-05-12', 'ailier', 'France');