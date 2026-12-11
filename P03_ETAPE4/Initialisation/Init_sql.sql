

SET NAMES 'utf8mb4';

-- Init_sql.sql (MySQL) : script principal, supprime puis recrée tout le projet P03 en appelant les autres fichiers.

-- 1 Nettoyage : suppression des vues et des tables
SOURCE P03_ETAPE4/Nettoyage/nettoyage_mysql.sql;

-- 2 Tables 
SOURCE Creation/Creation_Sql.sql;

-- 3 insertion
SOURCE Insertion/Insertion_Sql.sql;

-- 4 Vues
SOURCE P03_ETAPE4/Vues/vues_sql.sql;