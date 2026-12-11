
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

-- Tests :
-- DELETE FROM P03_Feuille_Match WHERE id_match = 2 AND id_joueuse = 1;
-- INSERT INTO P03_Feuille_Match VALUES (2, 1, 1);
-- SELECT * FROM P03_Stat_Joueuse WHERE id_joueuse = 1;
-- Test réussit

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

-- Test :
-- CALL P03_Ajouter_Joueuse('Dupont', 'Marie', '2000-05-12', 'ailier', 'France');
-- SELECT * FROM P03_Journal_Joueuse;
-- Test réussit 