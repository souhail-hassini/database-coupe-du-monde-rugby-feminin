--QUESTION 1

-- 1 REGEXP : affiche les 19 joueuses dont le prénom est réduit à des initiales (ex. « E. »), données incomplètes à compléter car les sources n'indiquent que l'initiale.

SELECT nom_joueuse, prenom_joueuse, id_equipe
FROM P03_Joueuse
WHERE prenom_joueuse ~ '^[A-Z]\.( [A-Z]\.)*$'
ORDER BY id_equipe, nom_joueuse;

-- QUESTION 2

-- 2-A-1 (syntaxe a) : affiche les 10 finales avec leur édition et leur stade, pour savoir où chaque finale s'est jouée.

SELECT E.annee_edition, E.pays_hote, M.date_match, S.nom_stade, S.ville_stade
<<<<<<< HEAD
FROM P03_dition  E, P03_Match M, P03_Stade S
=======
FROM P03_Edition E 
INNER JOIN P03_Match M ON E.id_edition = M.id_edition
INNER JOIN P03_Stade S ON M.id_stade = S.id_stade
>>>>>>> de46e7628888a1b68a6461156313b7140ce343f5
WHERE E.id_edition = M.id_edition
  AND M.id_stade = S.id_stade
  AND M.phase_match = 'finale'
ORDER BY E.annee_edition;

-- (syntaxe b) :  même résultat avec INNER JOIN ... ON.

SELECT E.annee_edition, E.pays_hote, M.date_match, S.nom_stade, S.ville_stade
<<<<<<< HEAD
FROM EP03_dition  E
  INNER JOIN P03_atch M ON E.id_edition = M.id_edition
  INNER JOIN P03_stade AS ON M.id_stade = S.id_stade
=======
FROM P03_Edition E
  INNER JOIN P03_Match M ON E.id_edition = M.id_edition
  INNER JOIN P03_Stade S ON M.id_stade = S.id_stade
>>>>>>> de46e7628888a1b68a6461156313b7140ce343f5
WHERE M.phase_match = 'finale'
ORDER BY E.annee_edition;

-- 2-A-2 (syntaxe a) : affiche les 30 joueuses titulaires de la finale 2022 avec leur équipe, pour connaître la composition des deux finalistes.-- Jointure interne de 5 tables (Edition - Match - Feuille_match - Joueuse - Equipe)

SELECT J.nom_joueuse, J.prenom_joueuse, J.poste, Q.nom_equipe
<<<<<<< HEAD
FROM P03_dition E, P03_Match M, P03_Feuille_Match F, P03_Joueuse J, P03_Equipe  Q
=======
FROM P03_Edition E
INNER JOiN P03_Match M ON E.id_edition = M.id_edition
INNER JOIN P03_Feuille_Match F ON M.id_match = F.id_match
INNER JOIN P03_Joueuse J ON F.id_joueuse = J.id_joueuse
INNER JOIN P03_Equipe Q ON J.id_equipe = Q.id_equipe
>>>>>>> de46e7628888a1b68a6461156313b7140ce343f5
WHERE E.id_edition = M.id_edition
  AND M.id_match = F.id_match
  AND F.id_joueuse = J.id_joueuse
  AND J.id_equipe = Q.id_equipe
  AND E.annee_edition = 2022
  AND M.phase_match = 'finale'
  AND F.titulaire = 1
ORDER BY Q.nom_equipe, J.nom_joueuse;

-- 2-A-2 (syntaxe b) : même résultat avec INNER JOIN ... ON.-- Les 4 jointures sont dans ON ; WHERE garde la finale 2022 et les titulaires (titulaire = 1).

SELECT J.nom_joueuse, J.prenom_joueuse, J.poste, Q.nom_equipe
<<<<<<< HEAD
FROM P03_Edition  E
  INNER JOIN P03_atch  M ON E.id_edition = M.id_edition
  INNER JOIN P03_Feuille_Match  F ON M.id_match = F.id_match
  INNER JOIN P03_Joueuse J ON F.id_joueuse = J.id_joueuse
  INNER JOIN P03_Equipe  Q ON J.id_equipe = Q.id_equipe
=======
FROM P03_Edition E
  INNER JOIN P03_Match M ON E.id_edition = M.id_edition
  INNER JOIN P03_Feuille_Match F ON M.id_match = F.id_match
  INNER JOIN P03_Joueuse J ON F.id_joueuse = J.id_joueuse
  INNER JOIN P03_Equipe Q ON J.id_equipe = Q.id_equipe
>>>>>>> de46e7628888a1b68a6461156313b7140ce343f5
WHERE E.annee_edition = 2022
  AND M.phase_match = 'finale'
  AND F.titulaire = 1
ORDER BY Q.nom_equipe, J.nom_joueuse;

-- 2-B-1 jointure externe qui montre le nombre de joueses des equipes, si il y a des equipes avec 0 joeuse alors la jointure externes les affiches quand même 
-- si en revanche aucune equipe n'est vide alors cette requete a le même résultat avec une jointure interne

SELECT DISTINCT e.nom_equipe ,COUNT(j.id_joueuse) as nb_joueuses
FROM P03_Equipe e
LEFT JOIN P03_Joueuse j
ON j.id_equipe = e.id_equipe
GROUP BY e.id_equipe , e.nom_equipe;

-- 2-B-2 jointure externe qui donne le nombre de match comptablisé dans le stade, si le stade compte 0 match (ce qui est possible car permis dans la table) alors cette requete l'affiche quand même 
-- si il y au moins 1 match dans chaque stade alors elle est iddentique à une jointure interne

SELECT DISTINCT s.nom_stade , COUNT(m.id_match)as nb_match
FROM P03_Stade s
LEFT JOIN P03_Match m 
ON m.id_stade = s.id_stade
GROUP BY s.id_stade,s.nom_stade;

-- 2-C Requete produit cartesien, Objectif : afficher les joueuses et leur équipe.

SELECT j.nom_joueuse, j.prenom_joueuse, e.nom_equipe
FROM P03_Joueuse j
CROSS JOIN P03_Equipe e
WHERE j.id_equipe = e.id_equipe;

-- 2.c Produit cartésien, Objectif : afficher chaque match avec le stade dans lequel il se déroule.

SELECT m.id_match, m.date_match, s.nom_stade
FROM P03_Match m
CROSS JOIN P03_Stade s
WHERE m.id_stade = s.id_stade;

-- QUESTION 3

-- A UNION : liste les pays qui ont organisé ou remporté une édition, sans doublon, pour mesurer le poids des nations dans la compétition.

SELECT pays_hote AS pays
FROM P03_Edition
UNION
SELECT q.nom_equipe
FROM P03_Equipe q
JOIN P03_Classement c ON c.id_equipe = q.id_equipe
WHERE c.pos_generale = 1
ORDER BY pays;

-- B INTERSECT : liste les pays qui ont à la fois organisé et remporté une édition, pour repérer ceux qui ont gagné chez eux.
SELECT pays_hote AS pays
FROM P03_Edition
INTERSECT
SELECT q.nom_equipe
FROM P03_Equipe q
JOIN P03_Classement c ON c.id_equipe = q.id_equipe
WHERE c.pos_generale = 1
ORDER BY pays;

-- C  EXCEPT : liste les équipes de l'édition 2025 absentes de 1991, pour identifier les nouvelles nations arrivées dans la compétition.

SELECT q.nom_equipe
FROM P03_Equipe q
JOIN P03_Classement c ON c.id_equipe = q.id_equipe
JOIN P03_Edition e ON e.id_edition = c.id_edition
WHERE e.annee_edition = 2025
EXCEPT
SELECT q.nom_equipe
FROM P03_Equipe q
JOIN P03_Classement c ON c.id_equipe = q.id_equipe
JOIN P03_Edition e ON e.id_edition = c.id_edition
WHERE e.annee_edition = 1991
ORDER BY nom_equipe;

-- QUESTION 4

-- 4-a Sous-requête avec = : affiche les 26 matchs de l'édition 2022, utile pour consulter le calendrier d'une édition sans connaître son identifiant (la sous-requête renvoie une seule valeur, l'id de l'édition).SELECT M.id_match, M.date_match, M.phase_match

FROM match AS M
WHERE M.id_edition = (SELECT E.id_edition
                      FROM P03_dition  E
                      WHERE E.annee_edition = 2022)
ORDER BY M.date_match;

-- 4-B Sous-requete Where avec IN, Objectif : afficher les joueuses appartenant à une équipe ayant terminé première de sa poule lors d'au moins une édition de la compétition.

SELECT nom_joueuse, prenom_joueuse
FROM P03_Joueuse
WHERE id_equipe IN (
    SELECT id_equipe
    FROM P03_Classement
    WHERE pos_poule = 1
);

-- 4-G Sous-requete avec ALL, Objectif : afficher les équipes ayant obtenu davantage de points que toutes les autres équipes de leur poule, pour une même édition.

SELECT c1.id_equipe, c1.id_edition, c1.pts_poule
FROM P03_Classement c1
WHERE c1.pts_poule > ALL (
    SELECT c2.pts_poule
    FROM P03_Classement c2
    WHERE c2.id_edition = c1.id_edition
      AND c2.lettre_poule = c1.lettre_poule
      AND c2.id_equipe <> c1.id_equipe
);