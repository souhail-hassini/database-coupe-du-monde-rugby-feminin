-- VUES

-- vue P03_V_Score_Totale : Calcule le score total de chaque équipe par match (non stocké, car dérivé) selon le barème de l'édition (essai à 4 pts en 1991, 5 ensuite).
-- Évite de refaire le calcul et les jointures, et sert de base aux fonctions et triggers (vainqueur, parcours, statistiques).

CREATE VIEW P03_V_Score_Totale AS
SELECT s.id_match, s.id_equipe, s.essais, s.transformations, s.penalites, s.drops,
       CASE WHEN e.annee_edition < 1992 THEN 4 ELSE 5 END * s.essais
       + 2 * s.transformations + 3 * s.penalites + 3 * s.drops AS score
FROM P03_Score s
JOIN P03_Match   m ON m.id_match   = s.id_match
JOIN P03_Edition e ON e.id_edition = m.id_edition;

-- Test : SELECT * FROM P03_V_Score_Totale WHERE id_match = 1;  -- les deux équipes du 1er match avec leur score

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

-- Test : SELECT * FROM P03_V_Resultat_Match WHERE phase_match = 'finale';  -- les finales de toutes les éditions avec le vainqueur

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