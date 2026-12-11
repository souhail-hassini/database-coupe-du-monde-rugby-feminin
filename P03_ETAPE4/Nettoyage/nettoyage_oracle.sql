-- Suppression complète de la base P03 (Oracle)

-- triggers
DROP TRIGGER P03_Trg_Stat_Joueuse;
DROP TRIGGER P03_Trig_Journal_Joueuse;

-- procédures et fonctions
DROP PROCEDURE P03_Ajouter_Joueuse;
DROP FUNCTION P03_Points_Equipe_Edition;
DROP FUNCTION P03_Joueuses_Equipe;
DROP PROCEDURE P03_Afficher_Titulaires_Finale;

-- types de la fonction table (le type tableau avant le type objet)
DROP TYPE P03_T_Joueuse_Tab;
DROP TYPE P03_T_Joueuse;

-- vues
DROP VIEW P03_V_Resultat_Match;
DROP VIEW P03_V_Classement_Edition;
DROP VIEW P03_V_Score_Totale;

-- tables des triggers
DROP TABLE P03_Stat_Joueuse CASCADE CONSTRAINTS;
DROP TABLE P03_Journal_Joueuse CASCADE CONSTRAINTS;

-- tables de base
DROP TABLE P03_Feuille_Match CASCADE CONSTRAINTS;
DROP TABLE P03_Score CASCADE CONSTRAINTS;
DROP TABLE P03_Classement CASCADE CONSTRAINTS;
DROP TABLE P03_Match CASCADE CONSTRAINTS;
DROP TABLE P03_Joueuse CASCADE CONSTRAINTS;
DROP TABLE P03_Edition CASCADE CONSTRAINTS;
DROP TABLE P03_Equipe CASCADE CONSTRAINTS;
DROP TABLE P03_Stade CASCADE CONSTRAINTS;