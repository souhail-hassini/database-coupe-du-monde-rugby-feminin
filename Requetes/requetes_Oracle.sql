-- 1 REGEXP : affiche les 19 joueuses dont le prénom est réduit à des initiales (ex. « E. »), données incomplètes à compléter car les sources n'indiquent que l'initiale.

SELECT nom_joueuse, prenom_joueuse, id_equipe
FROM P03_Joueuse
WHERE REGEXP_LIKE(prenom_joueuse, '^[A-Z]\.( [A-Z]\.)*$')
ORDER BY id_equipe, nom_joueuse;

-- 2-b-1 jointure externe qui montre le nombre de joueses des equipes, si il y a des equipes avec 0 joeuse alors la jointure externes les affiches quand même 
-- si en revanche aucune equipe n'est vide alors cette requete a le même résultat avec une jointure interne
SELECT DISTINCT e.nom_equipe ,COUNT(j.id_joueuse) as nb_joueuses
FROM P03_Equipe e
LEFT JOIN P03_Joueuse j
ON j.id_equipe = e.id_equipe
GROUP BY e.id_equipe , e.nom_equipe;

-- 2-b-2 jointure externe qui donne le nombre de match comptablisé dans le stade, si le stade compte 0 match (ce qui est possible car permis dans la table) alors cette requete l'affiche quand même 
-- si il y au moins 1 match dans chaque stade alors elle est iddentique à une jointure interne
SELECT DISTINCT s.nom_stade , COUNT(m.id_match)as nb_match
FROM P03_Stade s
LEFT JOIN P03_Match m 
ON m.id_stade = s.id_stade
GROUP BY s.id_stade,s.nom_stade;