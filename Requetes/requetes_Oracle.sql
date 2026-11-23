-- 1 Requête filtrant par expression rationnelle (fonction REGEXP_LIKE en Oracle)
-- Rôle : afficher les joueuses dont le prénom est réduit à des initiales (ex. « E. »).
-- Utilité : repérer les 19 données incomplètes (joueuses russes et samoanes) pour les compléter,
-- car les listes d'effectifs publiées dont elles viennent n'indiquent que l'initiale du prénom.

SELECT nom_joueuse, prenom_joueuse, id_equipe
FROM P03_Joueuse
WHERE REGEXP_LIKE(prenom_joueuse, '^[A-Z]\.( [A-Z]\.)*$')
ORDER BY id_equipe, nom_joueuse;