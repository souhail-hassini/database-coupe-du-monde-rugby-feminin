-- QUESTION 1

-- 1. REGEXP : affiche les 19 joueuses dont le prénom est réduit à des initiales (ex. « E. »), données incomplètes à compléter car les sources n'indiquent que l'initiale.

SELECT nom_joueuse, prenom_joueuse, id_equipe
FROM P03_Joueuse
WHERE prenom_joueuse REGEXP '^[A-Z]\\.( [A-Z]\\.)*$'
ORDER BY id_equipe, nom_joueuse;

-- QUESTION 2

-- 2-A-1 (syntaxe a) : les finales avec leur édition et leur stade
-- Jointure interne Edition - Match - Stade par produit cartésien restreint par WHERE. Seuls les matchs ayant une édition et un stade correspondants sont gardés.
SELECT E.annee_edition, E.pays_hote, M.date_match, S.nom_stade, S.ville_stade
FROM Edition AS E, Match AS M, Stade AS S
WHERE E.id_edition = M.id_edition
  AND M.id_stade = S.id_stade
  AND M.phase_match = 'finale'
ORDER BY E.annee_edition;

-- (syntaxe b) : même résultat avec la syntaxe explicite INNER JOIN
-- Les conditions de jointure sont dans ON, le filtre sur la phase dans WHERE.
SELECT E.annee_edition, E.pays_hote, M.date_match, S.nom_stade, S.ville_stade
FROM P03_Edition AS E
  INNER JOIN Match AS M ON E.id_edition = M.id_edition
  INNER JOIN Stade AS S ON M.id_stade = S.id_stade
WHERE M.phase_match = 'finale'
ORDER BY E.annee_edition;

-- Requête 2 (syntaxe a) : les joueuses titulaires de la finale 2022, avec leur équipe
-- Jointure interne de 5 tables (Edition - Match - Feuille_match - Joueuse - Equipe)
-- par produit cartésien restreint par WHERE.
SELECT J.nom_joueuse, J.prenom_joueuse, J.poste, Q.nom_equipe
FROM Edition AS E, Match AS M, Feuille_match AS F, Joueuse AS J, Equipe AS Q
WHERE E.id_edition = M.id_edition
  AND M.id_match = F.id_match
  AND F.id_joueuse = J.id_joueuse
  AND J.id_equipe = Q.id_equipe
  AND E.annee_edition = 2022
  AND M.phase_match = 'finale'
  AND F.titulaire = 1
ORDER BY Q.nom_equipe, J.nom_joueuse;

-- Requête 2 (syntaxe b) : même résultat avec INNER JOIN ... ON
-- Les 4 jointures sont dans ON ; WHERE garde la finale 2022 et les titulaires (titulaire = 1).
SELECT J.nom_joueuse, J.prenom_joueuse, J.poste, Q.nom_equipe
FROM Edition AS E
  INNER JOIN Match AS M ON E.id_edition = M.id_edition
  INNER JOIN Feuille_match AS F ON M.id_match = F.id_match
  INNER JOIN Joueuse AS J ON F.id_joueuse = J.id_joueuse
  INNER JOIN Equipe AS Q ON J.id_equipe = Q.id_equipe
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

-- C EXCEPT  : liste les équipes de l'édition 2025 absentes de 1991, pour identifier les nouvelles nations arrivées dans la compétition.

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

-- 4-a La sous-requête renvoie une seule valeur : l'id de l'édition 2022.
-- La requête principale garde les matchs dont l'id_edition est égal à cette valeur.
SELECT M.id_match, M.date_match, M.phase_match
FROM Match AS M
WHERE M.id_edition = (SELECT E.id_edition
                      FROM Edition AS E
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


QUESTION 5 

-- 5-A Version jointure : affiche les 245 joueuses titulaires dans au moins une finale, utile pour repérer les joueuses de finale ; 
-- DISTINCT est nécessaire car une joueuse titulaire de plusieurs finales apparaîtrait plusieurs fois (300 lignes avant élimination des doublons).

SELECT DISTINCT J.id_joueuse, J.nom_joueuse, J.prenom_joueuse
FROM P03_Joueuse J
  INNER JOIN P03_Feuille_Match F ON F.id_joueuse = J.id_joueuse
  INNER JOIN P03_Match M ON M.id_match = F.id_match
WHERE F.titulaire = 1
  AND M.phase_match = 'finale'
ORDER BY J.nom_joueuse, J.prenom_joueuse;

-- 5-B Version sous-requête (IN) : même résultat (245 joueuses) sans DISTINCT, car chaque joueuse est testée une seule fois.

SELECT J.id_joueuse, J.nom_joueuse, J.prenom_joueuse
FROM P03_Joueuse J
WHERE J.id_joueuse IN (SELECT F.id_joueuse
                       FROM P03_Feuille_Match F
                         INNER JOIN P03_Match M ON M.id_match = F.id_match
                       WHERE F.titulaire = 1
                         AND M.phase_match = 'finale')
ORDER BY J.nom_joueuse, J.prenom_joueuse;

-- 5-C Quelle requête est la plus efficace ?

-- La sous-requête (5-b) est plus adaptée : l'optimiseur la transforme en semi-jointure (PostgreSQL : Hash Semi Join), qui s'arrête dès qu'une correspondance est trouvée pour une joueuse et ne produit que 245 lignes.
-- La jointure (5-a) produit d'abord 300 lignes (une par joueuse et par finale jouée), puis doit éliminer les doublons avec DISTINCT, ce qui ajoute une étape de tri ou de hachage.
-- Sur cette petite base les temps sont quasi identiques (environ 0,7 ms chacune sous PostgreSQL) ; l'écart se creuserait avec de gros volumes.
-- Contrepartie : la jointure permet d'afficher aussi des colonnes de Feuille_Match ou de Match (date, phase) ; la sous-requête ne le permet pas.

-- 6-A : compter le nombre total de matchs de la compétition

SELECT COUNT(*) AS nb_total_matchs
FROM P03_Match;

-- 6-B : calculer le nombre total d'essais marqués

SELECT SUM(essais) AS total_essais
FROM P03_Score;

-- 10-A — Numéroter les équipes selon leur classement général
SELECT P03_Classement.id_edition,
       P03_Classement.id_equipe,
       P03_Classement.pos_generale,
       ROW_NUMBER() OVER (
           PARTITION BY P03_Classement.id_edition
           ORDER BY P03_Classement.pos_generale
       ) AS numero
FROM P03_Classement;
