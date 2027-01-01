sed -i '1s|.*|![Base de données de la Coupe du monde féminine de rugby à XV](docs/banner_rugby.svg)|' README.md
head -3 README.md

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Oracle](https://img.shields.io/badge/Oracle-F80000?style=flat-square&logo=oracle&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-336791?style=flat-square&logo=postgresql&logoColor=white)

Base de données relationnelle couvrant les **10 éditions de la Coupe du monde féminine de rugby à XV (1991 à 2025)** : éditions, équipes, stades, matchs, joueuses, classements, scores et feuilles de match.

Projet universitaire réalisé en **Licence 3 Informatique** à l'Université Le Havre Normandie, par un groupe de quatre étudiants : Chiraz Drouiche, Souhail Hassini, Louka Belhandouz et Walid Benyelloul.

**Périmètre :** modélisation conceptuelle et relationnelle, normalisation, implantation sur trois SGBD (PostgreSQL, MySQL, Oracle), chargement des données, requêtes SQL, puis vues, fonctions, procédures et triggers.

---

## Ma contribution

J'ai coordonné le projet et réalisé la majorité du travail : **136 des 214 commits du dépôt** (environ 64 %).

- Coordination de l'équipe : répartition des tâches, suivi de l'avancement et gestion du dépôt Git
- Écriture et correction des scripts de création et d'insertion pour PostgreSQL, MySQL et Oracle
- Responsable des tests : vérification des scripts et des requêtes sur les trois SGBD, et tests unitaires des vues, fonctions, procédures et triggers
- Correction des erreurs, réorganisation de l'architecture du dépôt et rédaction du README

---

## Modèle de données

Le modèle comporte **8 tables en forme normale de Boyce-Codd (BCNF)**, toutes préfixées par `P03_`.

| Table | Contenu | Lignes |
| --- | --- | ---: |
| `P03_Edition` | Éditions de la compétition | 10 |
| `P03_Equipe` | Sélections nationales | 24 |
| `P03_Stade` | Stades | 40 |
| `P03_Match` | Matchs | 298 |
| `P03_Classement` | Classements par édition | 132 |
| `P03_Score` | Détail des points par équipe et par match | 596 |
| `P03_Joueuse` | Joueuses | 2 420 |
| `P03_Feuille_Match` | Feuilles de match (titulaires et remplaçantes) | 13 629 |

**Choix de conception :** le score total d'une équipe n'est pas stocké, pour éviter toute redondance. Une vue le calcule à partir des essais, transformations, pénalités et drops, en tenant compte de l'évolution des règles : un essai valait 4 points en 1991 et 5 points à partir de 1994.

Le détail du modèle est présenté dans les rapports (voir [Rapports](#rapports)).

---

## Objets de la base (étape 4)

| Type | Objets |
| --- | --- |
| Vues | `P03_V_Score_Totale`, `P03_V_Resultat_Match`, `P03_V_Classement_Edition` |
| Procédures | `P03_Ajouter_Joueuse`, `P03_Afficher_Titulaires_Finale` |
| Fonctions | `P03_Points_Equipe_Edition`, `P03_Joueuses_Equipe` |
| Triggers | `P03_Trg_Stat_Joueuse`, `P03_Trig_Journal_Joueuse` |

Les vues existent sur les trois SGBD. Les fonctions, procédures et triggers sont implantés sur PostgreSQL et Oracle.

---

## Structure du dépôt

```
├── Creation/            Création des tables et des contraintes
├── Insertion/           Chargement des données
├── Requetes/            Requêtes SQL
├── Vues/                Vues
├── Fonction_Procedure/  Fonctions et procédures
├── Triggers/            Triggers
├── Nettoyage/           Suppression des objets
├── Initialisation/      Scripts qui enchaînent toutes les étapes
└── Rapports/            Rapports de conception (PDF)
```

Chaque dossier contient un fichier par SGBD, identifié par son suffixe : `_psql` (PostgreSQL), `_sql` (MySQL) et `_Oracle` (Oracle).

---

## Installation

Le dossier `Initialisation/` contient, pour chaque SGBD, un script qui crée la base et exécute toutes les étapes dans l'ordre. Lancez-le depuis la racine du dépôt :

```bash
# PostgreSQL
psql -U <utilisateur> -d <base> -f Initialisation/Init_psql.sql

# MySQL
mysql -u <utilisateur> -p <base> < Initialisation/Init_sql.sql

# Oracle (SQL*Plus)
sqlplus <utilisateur>@<service> @Initialisation/init_oracle.sql
```

Pour repartir d'une base vide, exécutez d'abord le script du dossier `Nettoyage/` correspondant à votre SGBD.

---

## Vérification et limites des données

Les pays hôtes, le nombre d'équipes, les vainqueurs, les finalistes et les scores des finales ont été vérifiés par rapport à Wikipédia. Le seul écart concerne la troisième place de 1991 : aucun match pour la troisième place n'a été joué cette année-là, et la base classe donc la Nouvelle-Zélande et la France ex æquo.

Limites connues :
- 367 dates de naissance manquantes ;
- 19 prénoms réduits à leur initiale ;
- feuilles de match incomplètes pour l'édition 1991 ;
- aucune joueuse enregistrée pour l'équipe Scottish Students ;
- 26 matchs sur 31 enregistrés pour l'édition 1994.

---

## Rapports

- [`Rapports/P03_Corrige.pdf`](Rapports/P03_Corrige.pdf) : modèle relationnel et choix de conception
- [`Rapports/P03_EA.pdf`](Rapports/P03_EA.pdf) : modèle entité/association, règles de cohérence et limites des données

---

## Versions

| Tag | Contenu |
| --- | --- |
| `etape2` | Création et insertion |
| `etape3` | Requêtes |
| `etape4` | Vues, fonctions, procédures et triggers |