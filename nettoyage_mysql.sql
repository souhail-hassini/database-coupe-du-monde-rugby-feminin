-- Suppression complète de la base P03 (MySQL) : vues et tables de la base courante (les triggers disparaissent avec leur table)

SET FOREIGN_KEY_CHECKS = 0;
SET SESSION group_concat_max_len = 1000000;

SET @liste = (SELECT GROUP_CONCAT(CONCAT('`', table_name, '`'))
              FROM information_schema.views
              WHERE table_schema = DATABASE());
SET @requete = IF(@liste IS NULL, 'DO 0', CONCAT('DROP VIEW IF EXISTS ', @liste));
PREPARE stmt FROM @requete;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @liste = (SELECT GROUP_CONCAT(CONCAT('`', table_name, '`'))
              FROM information_schema.tables
              WHERE table_schema = DATABASE()
                AND table_type = 'BASE TABLE');
SET @requete = IF(@liste IS NULL, 'DO 0', CONCAT('DROP TABLE IF EXISTS ', @liste));
PREPARE stmt FROM @requete;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET FOREIGN_KEY_CHECKS = 1;