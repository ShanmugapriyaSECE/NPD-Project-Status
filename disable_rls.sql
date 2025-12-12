-- RUN THIS IN SUPABASE SQL EDITOR TO FIX "LOCKED" DATABASE
-- This script completely opens the table for all users.

-- 1. Ensure RLS is OFF
ALTER TABLE public.npd_project_status DISABLE ROW LEVEL SECURITY;

-- 2. Grant full access to everyone (Authenticated and Anonymous)
GRANT ALL ON TABLE public.npd_project_status TO anon;
GRANT ALL ON TABLE public.npd_project_status TO authenticated;
GRANT ALL ON TABLE public.npd_project_status TO service_role;

-- 3. Grant sequence access (needed for auto-increment IDs)
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO anon, authenticated, service_role;
