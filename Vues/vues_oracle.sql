-- Score total (dérivé, donc calculé et non stocké) ; l'essai valait 4 points en 1991

CREATE VIEW P03_V_Score_totale AS
SELECT s.id_match, s.id_equipe, s.essais, s.transformations, s.penalites, s.drops,
       CASE WHEN e.annee_edition < 1992 THEN 4 ELSE 5 END * s.essais
       + 2 * s.transformations + 3 * s.penalites + 3 * s.drops AS score
FROM P03_Score s
JOIN P03_Match   m ON m.id_match   = s.id_match
JOIN P03_Edition e ON e.id_edition = m.id_edition;