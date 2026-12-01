--QUESTION 1

-- 1 REGEXP : affiche les 19 joueuses dont le prénom est réduit à des initiales (ex. « E. »), données incomplètes à compléter car les sources n'indiquent que l'initiale.

SELECT nom_joueuse, prenom_joueuse, id_equipe
FROM P03_Joueuse
WHERE prenom_joueuse ~ '^[A-Z]\.( [A-Z]\.)*$'
ORDER BY id_equipe, nom_joueuse;

-- QUESTION 2

-- 2-A-1 (syntaxe a) : affiche les 10 finales avec leur édition et leur stade, pour savoir où chaque finale s'est jouée.

SELECT E.annee_edition, E.pays_hote, M.date_match, S.nom_stade, S.ville_stade
FROM P03_Edition  E
INNER JOIN P03_Match M ON E.id_edition = M.id_edition
INNER JOIN P03_Stade S ON M.id_stade = S.id_stade
  WHERE M.phase_match = 'finale'
ORDER BY E.annee_edition;

-- 2-A-1  (syntaxe b) :  même résultat avec NATURAL JOIN, la jointure se fait automatiquement sur les colonnes communes (id_edition, id_stade).

SELECT E.annee_edition, E.pays_hote, M.date_match, S.nom_stade, S.ville_stade
FROM P03_Edition E
  NATURAL JOIN P03_Match M 
  NATURAL JOIN P03_Stade S
WHERE M.phase_match = 'finale'
ORDER BY E.annee_edition;

-- 2-A-2 (syntaxe a) : affiche les 30 joueuses titulaires de la finale 2022 avec leur équipe, pour connaître la composition des deux finalistes.
-- Jointure interne de 5 tables (Edition - Match - Feuille_match - Joueuse - Equipe)

SELECT J.nom_joueuse, J.prenom_joueuse, J.poste, Q.nom_equipe
FROM P03_Edition E 
  INNER JOIN P03_Match M ON E.id_edition = M.id_edition
  INNER JOIN P03_Feuille_Match F ON M.id_match = F.id_match
  INNER JOIN P03_Joueuse J ON F.id_joueuse = J.id_joueuse
  INNER JOIN P03_Equipe Q ON J.id_equipe = Q.id_equipe
WHERE E.annee_edition = 2022
  AND M.phase_match = 'finale'
  AND F.titulaire = 1
ORDER BY Q.nom_equipe, J.nom_joueuse;

-- 2-A-2 (syntaxe b) : même résultat avec NATURAL JOIN, la jointure se fait automatiquement sur id_equipe, id_joueuse, id_match et id_edition.

SELECT J.nom_joueuse, J.prenom_joueuse, J.poste, Q.nom_equipe
FROM P03_Joueuse J
  NATURAL JOIN P03_Equipe Q
  NATURAL JOIN P03_Feuille_Match  F 
  NATURAL JOIN P03_Match M
  NATURAL JOIN P03_Edition E
WHERE E.annee_edition = 2022
  AND M.phase_match = 'finale'
  AND F.titulaire = 1
ORDER BY Q.nom_equipe, J.nom_joueuse;

-- 2-B-1 LEFT OUTER JOIN (version externe de 2-A-1) : affiche pour chaque édition sa finale et son stade, même si une édition n'avait pas de finale.
-- Résultat identique à 2-A-1 (10 lignes) car chaque édition a une finale avec un stade.

SELECT  E.annee_edition, E.pays_hote, M.date_match, S.nom_stade, S.ville_stade
FROM P03_Edition E
  LEFT OUTER JOIN P03_Match M ON E.id_edition = M.id_edition AND M.phase_match = 'finale'
  LEFT OUTER JOIN P03_Stade S ON M.id_stade = S.id_stade
ORDER BY E.annee_edition;

-- 2-B-2 LEFT OUTER JOIN (version externe de 2-A-2) : affiche pour chaque équipe son nombre de titulaires dans la finale 2022, y compris les équipes qui n'y étaient pas (0).
-- Résultat différent de 2-A-2 : 24 lignes au lieu de 30, les deux finalistes (Angleterre et Nouvelle-Zélande) ont 15 titulaires.

SELECT Q.nom_equipe, COUNT(T.id_joueuse) AS nb_titulaires_finale
FROM P03_Equipe Q
  LEFT OUTER JOIN P03_Joueuse J ON J.id_equipe = Q.id_equipe
  LEFT OUTER JOIN (SELECT F.id_joueuse
   FROM P03_Feuille_Match F
      INNER JOIN P03_Match M ON M.id_match = F.id_match
      INNER JOIN P03_Edition E ON E.id_edition = M.id_edition
  WHERE E.annee_edition = 2022
    AND M.phase_match = 'finale'
    AND F.titulaire = 1) T ON T.id_joueuse = J.id_joueuse
GROUP BY Q.id_equipe, Q.nom_equipe
ORDER BY nb_titulaires_finale DESC, Q.nom_equipe;

-- 2-C-1 Produit cartésien (virgule) restreint par WHERE : même résultat que 2-A-1 (10 finales) ; sans la restriction, on obtiendrait toutes les combinaisons édition x match x stade.

SELECT E.annee_edition, E.pays_hote, M.date_match, S.nom_stade, S.ville_stade
FROM P03_Edition E, P03_Match M, P03_Stade S
WHERE E.id_edition = M.id_edition
  AND M.id_stade = S.id_stade
  AND M.phase_match = 'finale'
ORDER BY E.annee_edition;

-- 2-C-2 Produit cartésien (virgule) restreint par WHERE : même résultat que 2-A-2 (30 titulaires de la finale 2022) ; sans la restriction, on obtiendrait toutes les combinaisons des 5 tables.

SELECT J.nom_joueuse, J.prenom_joueuse, J.poste, Q.nom_equipe
FROM P03_Edition E, P03_Match M, P03_Feuille_Match F, P03_Joueuse J, P03_Equipe Q
WHERE E.id_edition = M.id_edition
  AND M.id_match = F.id_match
  AND F.id_joueuse = J.id_joueuse
  AND J.id_equipe = Q.id_equipe
  AND E.annee_edition = 2022
  AND M.phase_match = 'finale'
  AND F.titulaire = 1
ORDER BY Q.nom_equipe, J.nom_joueuse;


-- 2-D Comparaison des temps d'exécution sous PSQL (\timing on, médiane de 7 exécutions) :

-- Jointure n°1 (finales, éditions, stades) : INNER JOIN = 4,9 ms ; NATURAL JOIN = 4,5 ms ; LEFT OUTER JOIN = 4,5 ms ; produit cartésien + WHERE = 5,2 ms

-- Jointure n°2 (titulaires de la finale 2022) : INNER JOIN = 7,6 ms ; NATURAL JOIN = 7,6 ms ; produit cartésien + WHERE = 5,8 ms ; LEFT OUTER JOIN (2-B-2) = 9,0 ms

-- Les écritures INNER JOIN, NATURAL JOIN et produit cartésien + WHERE ont des temps équivalents : l'optimiseur de PostgreSQL traite le produit cartésien restreint par WHERE comme une vraie jointure (même plan d'exécution) et n'exécute pas toutes les combinaisons. Choisir entre elles est une question de lisibilité.

-- Les écarts de 1 à 2 ms entre ces écritures relèvent du bruit de mesure, la base étant petite et \timing incluant le temps de communication avec le serveur.

-- 2-B-2 est un peu plus lente (environ 9 ms) : la jointure externe doit parcourir toutes les joueuses pour conserver les équipes sans titulaire, alors que les versions internes ne partent que des 30 titulaires de la finale 2022. L'écart est faible sur une base aussi petite.

-- EXPLAIN donne exactement le même plan d'exécution pour ces trois écritures : l'optimiseur réécrit le produit cartésien en jointure, d'où des temps équivalents.


-- QUESTION 3

-- 3-A UNION : liste les pays qui ont organisé ou remporté une édition, sans doublon, pour mesurer le poids des nations dans la compétition.

SELECT pays_hote AS pays
FROM P03_Edition
UNION
SELECT q.nom_equipe
FROM P03_Equipe q
INNER JOIN P03_Classement c ON c.id_equipe = q.id_equipe
WHERE c.pos_generale = 1
ORDER BY pays;

-- 3-B INTERSECT : liste les pays qui ont à la fois organisé et remporté une édition, pour repérer ceux qui ont gagné chez eux.

SELECT pays_hote AS pays
FROM P03_Edition
INTERSECT
SELECT q.nom_equipe
FROM P03_Equipe q
INNER JOIN P03_Classement c ON c.id_equipe = q.id_equipe
WHERE c.pos_generale = 1
ORDER BY pays;

-- 3-C EXCEPT : liste les équipes de l'édition 2025 absentes de l'édition 1991, pour repérer celles qui n'ont pas participé à la toute première édition.

SELECT q.nom_equipe
FROM P03_Equipe q
INNER JOIN P03_Classement c ON c.id_equipe = q.id_equipe
INNER JOIN P03_Edition e ON e.id_edition = c.id_edition
WHERE e.annee_edition = 2025
EXCEPT
SELECT q.nom_equipe
FROM P03_Equipe q
INNER JOIN P03_Classement c ON c.id_equipe = q.id_equipe
INNER JOIN P03_Edition e ON e.id_edition = c.id_edition
WHERE e.annee_edition = 1991
ORDER BY nom_equipe;

-- QUESTION 4

-- 4-A Sous-requête avec = : affiche les 26 matchs de l'édition 2022
-- Utile pour consulter le calendrier d'une édition sans connaître son identifiant 

SELECT M.id_match, M.date_match, M.phase_match
 FROM P03_Match  M
    WHERE M.id_edition = (SELECT E.id_edition
                      FROM P03_Edition  E
                      WHERE E.annee_edition = 2022)
ORDER BY M.date_match;

-- 4-B Sous-requête avec IN : affiche les 1 157 joueuses dont l'équipe a terminé première de sa poule au moins une fois.
-- Utile pour repérer les nations qui dominent leur poule ; IN est nécessaire car la sous-requête renvoie plusieurs équipes (et non une seule valeur comme avec =).

SELECT nom_joueuse, prenom_joueuse
FROM P03_Joueuse
WHERE id_equipe IN (
    SELECT id_equipe
    FROM P03_Classement
    WHERE pos_poule = 1
);

-- 4-C Sous-requête dans la clause FROM : affiche les 22 villes dont la capacité moyenne des stades dépasse 4 000 places, avec leur nombre de stades.
-- Utile pour repérer les villes capables d'accueillir de grands matchs.

SELECT T.ville_stade , T.nb_stade , T.cap_moy
FROM (SELECT ville_stade , COUNT(*) as nb_stade, ROUND(AVG(capacite_stade)) as cap_moy
  FROM P03_Stade 
  GROUP BY ville_stade) T
WHERE T.cap_moy > 4000
ORDER BY T.cap_moy DESC, T.ville_stade;


-- 4-D Sous-requête imbriquée dans une autre sous-requête : affiche les 156 joueuses de l'équipe championne de l'édition 2022 (Nouvelle-Zélande). 
-- Utile pour connaître l'effectif du vainqueur sans en connaître l'identifiant ; la sous-requête la plus interne trouve l'édition, la suivante trouve l'équipe classée 1re.

SELECT J.nom_joueuse, J.prenom_joueuse, J.poste
FROM P03_Joueuse J
WHERE J.id_equipe = (SELECT C.id_equipe
   FROM P03_Classement C
   WHERE C.pos_generale = 1
   AND C.id_edition = (SELECT E.id_edition
   FROM P03_Edition E
   WHERE E.annee_edition = 2022))
ORDER BY J.nom_joueuse;


-- 4-E Sous-requête synchronisée (corrélée) : affiche la joueuse la plus âgée de chaque équipe (23 équipes).
-- Utile pour connaître le doyen de chaque nation ; la sous-requête est recalculée pour chaque joueuse car elle dépend de son équipe (J.id_equipe), et les joueuses sans date de naissance sont ignorées.

SELECT Q.nom_equipe, J.nom_joueuse, J.prenom_joueuse, J.date_naissance
FROM P03_Joueuse J
  INNER JOIN P03_Equipe Q ON Q.id_equipe = J.id_equipe
WHERE J.date_naissance = (SELECT MIN(J2.date_naissance)
    FROM P03_Joueuse J2
    WHERE J2.id_equipe = J.id_equipe)
ORDER BY J.date_naissance, Q.nom_equipe;

-- 4-F Sous-requête avec ANY : affiche les 20 stades dont la capacité dépasse celle d'au moins un stade ayant accueilli une finale (le plus petit en compte 5 000).
-- Utile pour repérer les stades assez grands pour organiser une finale.

SELECT S.nom_stade, S.ville_stade, S.capacite_stade
FROM P03_Stade S
WHERE S.capacite_stade > ANY (SELECT S2.capacite_stade
        FROM P03_Stade S2
        INNER JOIN P03_Match M ON M.id_stade = S2.id_stade
        WHERE M.phase_match = 'finale')
ORDER BY S.capacite_stade DESC, S.nom_stade;

-- 4-G Sous-requete avec ALL, Objectif : afficher les équipes ayant obtenu davantage de points que toutes les autres équipes de leur poule, pour une même édition.
-- Utile pour identifier les vainqueurs de poule sans ambiguïté ; en cas d'égalité en tête, aucune équipe n'est renvoyée pour cette poule.


SELECT c1.id_equipe, c1.id_edition, c1.pts_poule
FROM P03_Classement c1
WHERE c1.pts_poule > ALL (
    SELECT c2.pts_poule
    FROM P03_Classement c2
    WHERE c2.id_edition = c1.id_edition
      AND c2.lettre_poule = c1.lettre_poule
      AND c2.id_equipe <> c1.id_equipe
);

-- QUESTION 5 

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

-- Réponse : c'est la sous-requête (5-b), même si l'écart est faible sur cette petite base.
-- Raison : l'optimiseur la transforme en semi-jointure (PostgreSQL : Hash Semi Join) : chaque joueuse n'est retenue qu'une seule fois, sans produire de doublons, et on obtient directement les 245 lignes.
-- La jointure (5-a) produit d'abord 300 lignes (une par joueuse et par finale jouée), puis doit éliminer les doublons avec DISTINCT, ce qui ajoute une étape de tri (Sort puis Unique).
-- Mesures : temps quasi identiques sous PostgreSQL (environ 7,7 ms pour la jointure et 7,1 ms pour la sous-requête) ; l'écart se creuserait avec de gros volumes.
-- Contrepartie : la jointure permet d'afficher aussi des colonnes de Feuille_Match ou de Match (date, phase) ; la sous-requête ne le permet pas.

-- QUESTION 6 

-- 6-A COUNT, MIN, MAX, AVG, SUM : calcule le nombre de stades (40), leurs capacités minimale (300), maximale (82 000), moyenne (15 863) et totale (634 533).
-- Utile pour décrire l'ensemble des infrastructures de la compétition.

SELECT COUNT(*) AS nb_stades,
       MIN(capacite_stade) AS capacite_min,
       MAX(capacite_stade) AS capacite_max,
       ROUND(AVG(capacite_stade)) AS capacite_moyenne,
       SUM(capacite_stade) AS capacite_totale
FROM P03_Stade;

-- 6-B COUNT(*) et COUNT(colonne) : compare le nombre de joueuses (2 420) et le nombre de dates de naissance renseignées (2 053).
-- Utile pour mesurer les données manquantes (367 dates inconnues) ; COUNT(colonne) ignore les valeurs NULL, contrairement à COUNT(*).

SELECT COUNT(*) AS nb_joueuses,
       COUNT(date_naissance) AS nb_dates_connues,
       COUNT(*) - COUNT(date_naissance) AS nb_dates_inconnues
FROM P03_Joueuse;

-- QUESTION 7

-- 7-1 GROUP BY avec COUNT : compte les joueuses par poste.
-- Utile pour repérer les postes les plus et les moins représentés (troisième ligne : 449, arrière : 155).

SELECT poste, COUNT(*) AS nb_joueuses
FROM P03_Joueuse
GROUP BY poste
ORDER BY nb_joueuses DESC;


-- 7-2 GROUP BY avec COUNT, MIN, MAX et AVG : affiche pour chaque équipe son nombre d'éditions jouées, sa meilleure et sa pire place et sa place moyenne.
-- Utile pour comparer les nations sur l'ensemble de la compétition (l'Angleterre a la meilleure moyenne : 1,8 sur 10 éditions).

SELECT Q.nom_equipe, COUNT(*) AS nb_editions, MIN(C.pos_generale) AS meilleure_place, 
                     MAX(C.pos_generale) AS pire_place, ROUND(AVG(C.pos_generale), 1) AS place_moyenne
FROM P03_Equipe Q
INNER JOIN P03_Classement C ON C.id_equipe = Q.id_equipe
GROUP BY Q.id_equipe, Q.nom_equipe
ORDER BY place_moyenne, Q.nom_equipe;

-- QUESTION 8

-- 8-A HAVING avec COUNT : affiche les 12 équipes qui ont plus de 100 joueuses recensées dans la base, utile pour repérer les nations les mieux documentées ; HAVING filtre après le regroupement, car la condition porte sur un résultat de COUNT (WHERE ne peut pas le faire).

SELECT Q.nom_equipe, COUNT(*) AS nb_joueuses
FROM P03_Equipe Q
  INNER JOIN P03_Joueuse J ON J.id_equipe = Q.id_equipe
GROUP BY Q.id_equipe, Q.nom_equipe
HAVING COUNT(*) > 100
ORDER BY nb_joueuses DESC, Q.nom_equipe;

-- 8-B HAVING avec AVG : affiche les équipes qui marquent en moyenne plus de 5 essais par match (la Nouvelle-Zélande avec 7,0 et l'Angleterre avec 5,7).
-- Utile pour identifier les équipes les plus offensives de la compétition.

SELECT Q.nom_equipe, COUNT(*) AS nb_matchs, ROUND(AVG(S.essais), 1) AS essais_par_match
FROM P03_Score S
  INNER JOIN P03_Equipe Q ON Q.id_equipe = S.id_equipe
GROUP BY Q.id_equipe, Q.nom_equipe
HAVING AVG(S.essais) > 5
ORDER BY essais_par_match DESC, Q.nom_equipe;


--QUESTION 9

-- 9 Auto-jointure sur P03_Score : associe sur une même ligne les deux équipes d'un même match avec leurs essais.
-- Utile pour lire chaque rencontre sur une seule ligne (la table Score a une ligne par équipe et par match).


SELECT M.date_match, M.phase_match, Q1.nom_equipe AS equipe_1, S1.essais AS essais_1, 
                                    S2.essais AS essais_2, Q2.nom_equipe AS equipe_2
FROM P03_Score S1
JOIN P03_Score S2 ON S2.id_match = S1.id_match AND S1.id_equipe < S2.id_equipe
JOIN P03_Match M ON M.id_match = S1.id_match
JOIN P03_Equipe Q1 ON Q1.id_equipe = S1.id_equipe
JOIN P03_Equipe Q2 ON Q2.id_equipe = S2.id_equipe
ORDER BY M.date_match, M.id_match;

--Question 10

-- 10-A PARTITION BY et ORDER BY avec ROW_NUMBER et RANK : numérote les équipes de chaque édition selon leur classement général.
-- Utile pour obtenir le rang de chaque nation par édition ; ROW_NUMBER départage les ex æquo arbitrairement (3 et 4 pour la Nouvelle-Zélande et la France en 1991) alors que RANK leur donne le même rang (3 et 3).

SELECT E.annee_edition, Q.nom_equipe, C.pos_generale,
       ROW_NUMBER() OVER (PARTITION BY C.id_edition ORDER BY C.pos_generale) AS numero,
       RANK() OVER (PARTITION BY C.id_edition ORDER BY C.pos_generale) AS rang
FROM P03_Classement C
  INNER JOIN P03_Edition E ON E.id_edition = C.id_edition
  INNER JOIN P03_Equipe Q ON Q.id_equipe = C.id_equipe
ORDER BY E.annee_edition, C.pos_generale, Q.nom_equipe;

-- 10-B Cadre ROWS et RANGE : compte cumulativement les matchs de l'édition 2022 au fil des dates.
-- Utile pour suivre l'avancement du tournoi ; ROWS compte ligne par ligne (1, 2, 3), alors que RANGE regroupe les matchs de même date (3, 3, 3), d'où des valeurs différentes les jours à plusieurs matchs.

SELECT M.date_match, M.phase_match,
  COUNT(*) OVER (ORDER BY M.date_match, M.id_match
      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumul_rows,
  COUNT(*) OVER (ORDER BY M.date_match
      RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumul_range
FROM P03_Match M
  INNER JOIN P03_Edition E ON E.id_edition = M.id_edition
WHERE E.annee_edition = 2022
ORDER BY M.date_match, M.id_match;


-- 10-C LAG avec PARTITION BY : affiche pour chaque équipe son classement général et celui de l'édition précédente, avec la progression (positive si elle a gagné des places).
-- utile pour suivre l'évolution de chaque nation d'une édition à l'autre ; la première participation n'a pas d'édition précédente (NULL).

SELECT Q.nom_equipe, E.annee_edition, C.pos_generale,
       LAG(C.pos_generale) OVER (PARTITION BY C.id_equipe ORDER BY E.annee_edition) AS pos_precedente,
       LAG(C.pos_generale) OVER (PARTITION BY C.id_equipe ORDER BY E.annee_edition) - C.pos_generale AS progression
FROM P03_Classement C
  INNER JOIN P03_Edition E ON E.id_edition = C.id_edition
  INNER JOIN P03_Equipe Q ON Q.id_equipe = C.id_equipe
ORDER BY Q.nom_equipe, E.annee_edition;