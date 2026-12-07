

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

