-- Suppression complète de la base P03 (Oracle) : triggers, vues, séquences, procédures, fonctions, types puis tables du schéma courant

BEGIN
    FOR o IN (SELECT object_type, object_name
              FROM user_objects
              WHERE object_type IN ('TRIGGER', 'VIEW', 'MATERIALIZED VIEW', 'SEQUENCE',
                                    'PROCEDURE', 'FUNCTION', 'PACKAGE', 'SYNONYM')
                AND generated = 'N') LOOP
        EXECUTE IMMEDIATE 'DROP ' || o.object_type || ' "' || o.object_name || '"';
    END LOOP;

    FOR o IN (SELECT object_name
              FROM user_objects
              WHERE object_type = 'TYPE'
                AND generated = 'N') LOOP
        EXECUTE IMMEDIATE 'DROP TYPE "' || o.object_name || '" FORCE';
    END LOOP;

    FOR t IN (SELECT table_name
              FROM user_tables
              WHERE table_name NOT LIKE 'BIN$%') LOOP
        EXECUTE IMMEDIATE 'DROP TABLE "' || t.table_name || '" CASCADE CONSTRAINTS PURGE';
    END LOOP;
END;
/