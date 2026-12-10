-- Suppression complète de la base P03 (PostgreSQL) : vues, tables (et leurs triggers), séquences, fonctions et procédures du schéma courant

DO $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN SELECT table_name FROM information_schema.views
             WHERE table_schema = current_schema() LOOP
        EXECUTE 'DROP VIEW IF EXISTS ' || quote_ident(r.table_name) || ' CASCADE';
    END LOOP;

    FOR r IN SELECT matviewname FROM pg_matviews
             WHERE schemaname = current_schema() LOOP
        EXECUTE 'DROP MATERIALIZED VIEW IF EXISTS ' || quote_ident(r.matviewname) || ' CASCADE';
    END LOOP;

    FOR r IN SELECT tablename FROM pg_tables
             WHERE schemaname = current_schema() LOOP
        EXECUTE 'DROP TABLE IF EXISTS ' || quote_ident(r.tablename) || ' CASCADE';
    END LOOP;

    FOR r IN SELECT sequencename FROM pg_sequences
             WHERE schemaname = current_schema() LOOP
        EXECUTE 'DROP SEQUENCE IF EXISTS ' || quote_ident(r.sequencename) || ' CASCADE';
    END LOOP;

    FOR r IN SELECT p.oid::regprocedure::text AS signature, p.prokind
             FROM pg_proc p
               INNER JOIN pg_namespace n ON n.oid = p.pronamespace
             WHERE n.nspname = current_schema()
               AND p.prokind IN ('f', 'p') LOOP
        IF r.prokind = 'p' THEN
            EXECUTE 'DROP PROCEDURE IF EXISTS ' || r.signature || ' CASCADE';
        ELSE
            EXECUTE 'DROP FUNCTION IF EXISTS ' || r.signature || ' CASCADE';
        END IF;
    END LOOP;
END;
$$;