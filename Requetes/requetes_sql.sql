-- QUESTION 1

-- 1. REGEXP : affiche les 19 joueuses dont le prénom est réduit à des initiales (ex. « E. »), données incomplètes à compléter car les sources n'indiquent que l'initiale.

SELECT nom_joueuse, prenom_joueuse, id_equipe
FROM P03_Joueuse
WHERE prenom_joueuse REGEXP '^[A-Z]\\.( [A-Z]\\.)*$'
ORDER BY id_equipe, nom_joueuse;

-- QUESTION 2

-- 2-C Requete produit cartesien, Objectif : afficher les joueuses et leur équipe.

SELECT j.nom_joueuse, j.prenom_joueuse, e.nom_equipe
FROM P03_Joueuse j
CROSS JOIN P03_Equipe e
WHERE j.id_equipe = e.id_equipe;

-- 4-b Sous-requete Where avec IN, Objectif : afficher les joueuses appartenant à une équipe ayant terminé première de sa poule lors d'au moins une édition de la compétition.

SELECT nom_joueuse, prenom_joueuse
FROM P03_Joueuse
WHERE id_equipe IN (
    SELECT id_equipe
    FROM P03_Classement
    WHERE pos_poule = 1
);

-- 4-g Sous-requete avec ALL, Objectif : afficher les équipes ayant obtenu davantage de points que toutes les autres équipes de leur poule, pour une même édition.

SELECT c1.id_equipe, c1.id_edition, c1.pts_poule
FROM P03_Classement c1
WHERE c1.pts_poule > ALL (
    SELECT c2.pts_poule
    FROM P03_Classement c2
    WHERE c2.id_edition = c1.id_edition
      AND c2.lettre_poule = c1.lettre_poule
      AND c2.id_equipe <> c1.id_equipe
);

-- QUESTION 3

-- 3 UNION : liste les pays qui ont organisé ou remporté une édition, sans doublon, pour mesurer le poids des nations dans la compétition.

SELECT pays_hote AS pays
FROM P03_Edition
UNION
SELECT q.nom_equipe
FROM P03_Equipe q
JOIN P03_Classement c ON c.id_equipe = q.id_equipe
WHERE c.pos_generale = 1
ORDER BY pays;

-- 3 INTERSECT : liste les pays qui ont à la fois organisé et remporté une édition, pour repérer ceux qui ont gagné chez eux.

SELECT pays_hote AS pays
FROM P03_Edition
INTERSECT
SELECT q.nom_equipe
FROM P03_Equipe q
JOIN P03_Classement c ON c.id_equipe = q.id_equipe
WHERE c.pos_generale = 1
ORDER BY pays; 

