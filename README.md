# Coupe du monde féminine de rugby à XV : base de données

Base de données relationnelle sur les 10 éditions de la Coupe du monde féminine de rugby à XV (1991 à 2025) : éditions, équipes, stades, matchs, joueuses, classements, scores et feuilles de match.

Le projet couvre la modélisation, l'implantation dans trois SGBD (PostgreSQL, MySQL, Oracle), l'alimentation, les requêtes SQL, puis les vues, fonctions, procédures et triggers.

Projet de SGBD (L3 Informatique, Université Le Havre Normandie), réalisé à quatre : Chiraz Drouiche, Souhail Hassini, Louka Belhandouz, Walid Benyelloul.

## Ce que contient la base

| Table | Lignes | Table | Lignes |
|---|---|---|---|
| Edition | 10 | Classement | 132 |
| Equipe | 24 | Score | 596 |
| Stade | 40 | Joueuse | 2 420 |
| Match | 298 | Feuille_Match | 13 629 |

Huit tables en BCNF, toutes préfixées `P03_`. Le score total d'une équipe dans un match n'est pas stocké : il est calculé par une vue, à partir des essais, transformations, pénalités et drops (l'essai vaut 4 points en 1991, 5 points ensuite).

Au-dessus des tables, l'étape 4 ajoute :

| Objet | Rôle |
|---|---|
| Vue `P03_V_Score_Totale` | points et score total de chaque équipe dans chaque match |
| Vue `P03_V_Resultat_Match` | un match par ligne : édition, date, phase, stade, deux équipes, points, vainqueur |
| Vue `P03_V_Classement_Edition` | classement de chaque équipe par édition |
| Procédure `P03_Ajouter_Joueuse` | ajoute une joueuse à partir du nom de son équipe |
| Fonction `P03_Points_Equipe_Edition` | total de points d'une équipe sur une édition |
| Fonction `P03_Joueuses_Equipe` | effectif d'une équipe, interrogeable comme une table |
| Procédure `P03_Afficher_Titulaires_Finale` | titulaires des deux finalistes d'une édition (curseur paramétré) |
| Trigger `P03_Trg_Stat_Joueuse` | tient à jour, ligne par ligne, les matchs et titularisations de chaque joueuse |
| Trigger `P03_Trig_Journal_Joueuse` | ajoute une ligne de journal par instruction sur la table des joueuses |

## Structure du dépôt

```
Creation/             création des tables
Insertion/            alimentation (mêmes données dans les trois SGBD)
Requetes/             requêtes SQL commentées (jointures, ensembles, sous-requêtes, agrégats)
Vues/                 vues
Fonction_Procedure/   fonctions et procédures (PostgreSQL et Oracle)
Triggers/             triggers (PostgreSQL et Oracle)
Nettoyage/            suppression de tous les objets du projet
Initialisation/       scripts qui enchaînent nettoyage, création, insertion, vues, routines et triggers
Rapports/             rapports du projet (modèle relationnel, modèle entité/association)
```

Chaque dossier contient un fichier par SGBD (`..._psql`, `..._sql` pour MySQL, `..._Oracle`).

## Installation

Lancer les scripts depuis la racine du dépôt : les chemins sont relatifs. Les scripts d'initialisation commencent par un nettoyage, donc ils peuvent être relancés sans risque ; au premier lancement, le nettoyage signale que certains objets n'existent pas, c'est normal.

**PostgreSQL**

```
psql -d ma_base -f Initialisation/Init_psql.sql
```

**MySQL** (le script s'arrête aux vues : MySQL n'a ni routines ni triggers dans ce projet)

```
mysql --default-character-set=utf8mb4 ma_base
mysql> SOURCE Initialisation/Init_sql.sql;
```

**Oracle** (SQL*Plus)

```
sqlplus utilisateur@service
SQL> @Initialisation/init_oracle.sql
```

## Limites des données

Les sources ne sont pas complètes, et la base le reflète plutôt que d'inventer :

- 367 dates de naissance manquantes ;
- 19 prénoms réduits à une initiale ;
- feuilles de match de 1991 incomplètes ;
- l'équipe Scottish Students n'a pas de joueuses ;
- 26 matchs enregistrés pour 1994, alors que 31 ont été joués.

Les pays hôtes, nombres d'équipes, vainqueurs, finalistes et scores de finale des 10 éditions ont été comparés à la page Wikipédia de la compétition : ils concordent. Le seul écart est la 3e place de 1991 (pas de match de classement) : la base donne la Nouvelle-Zélande et la France ex æquo.

## Rapports

- `Rapports/P03_Corrige.pdf` : modèle relationnel et choix de conception.
- `Rapports/P03_EA.pdf` : modèle entité/association, règles de cohérence et limites des données.

## Versions du dépôt

Les tags `etape2`, `etape3` et `etape4` marquent respectivement la création et l'insertion, les requêtes, puis les vues, fonctions, procédures et triggers.