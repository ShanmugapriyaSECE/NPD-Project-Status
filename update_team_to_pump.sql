-- Update the team constraint to change PVMP to PUMP
-- Run this in your Supabase SQL Editor

-- First, drop the old constraint
ALTER TABLE public.npd_project_status 
DROP CONSTRAINT IF EXISTS npd_project_status_team_check;

-- Add the new constraint with PUMP instead of PVMP
ALTER TABLE public.npd_project_status 
ADD CONSTRAINT npd_project_status_team_check 
CHECK (team IN ('2W', '4W', 'SAS', 'PUMP'));

-- Update any existing PVMP records to PUMP (if any)
UPDATE public.npd_project_status 
SET team = 'PUMP' 
WHERE team = 'PVMP';
