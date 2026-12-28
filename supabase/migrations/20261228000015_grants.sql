-- New Supabase projects no longer grant the API roles access to tables
-- created in SQL; without this every query fails with "permission denied".
-- Safe: every public table has row level security (anon/authenticated see
-- only what the policies allow). Idempotent; a no-op on older projects.
grant usage on schema public to anon, authenticated, service_role;
grant all on all tables in schema public to anon, authenticated, service_role;
grant all on all sequences in schema public to anon, authenticated, service_role;
grant execute on all functions in schema public to anon, authenticated, service_role;
alter default privileges in schema public grant all on tables to anon, authenticated, service_role;
alter default privileges in schema public grant all on sequences to anon, authenticated, service_role;
alter default privileges in schema public grant execute on functions to anon, authenticated, service_role;

-- keep the cron scheduler server-only (see 20261005000003_cron.sql)
revoke all on function public.siteflow_schedule_tick(text, text, text) from public, anon, authenticated;
