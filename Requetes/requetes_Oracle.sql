-- 1 REGEXP : affiche les 19 joueuses dont le prénom est réduit à des initiales (ex. « E. »), données incomplètes à compléter car les sources n'indiquent que l'initiale.

SELECT nom_joueuse, prenom_joueuse, id_equipe
FROM P03_Joueuse
WHERE REGEXP_LIKE(prenom_joueuse, '^[A-Z]\.( [A-Z]\.)*$')
ORDER BY id_equipe, nom_joueuse;