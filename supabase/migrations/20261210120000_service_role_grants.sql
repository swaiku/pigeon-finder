-- Même cause que 20261102120000_table_grants.sql : sans droits par défaut sur
-- `public`, service_role reçoit "permission denied" (42501). Les Edge Functions
-- dataset-sync et delete-account l'utilisent, donc aucune photo n'était copiée
-- dans le bucket `dataset`. service_role est le rôle admin du serveur (il
-- contourne déjà la RLS) : on lui rend les droits que Supabase lui donnait.
grant all on all tables in schema public to service_role;
alter default privileges in schema public grant all on tables to service_role;
