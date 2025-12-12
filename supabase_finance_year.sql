-- CRITICAL STEP: Run this in your Supabase SQL Editor to make your app work!

-- 1. Add the column 'finance_year' to your table if it doesn't exist
ALTER TABLE npd_project_status 
ADD COLUMN IF NOT EXISTS finance_year TEXT DEFAULT '2024-25';

-- 2. MIGRATE OLD DATA: Assign all existing projects to '2024-25'
-- This brings back your "missing" data when you select "FY 2024-25" in the dashboard.
UPDATE npd_project_status 
SET finance_year = '2024-25' 
WHERE finance_year IS NULL OR finance_year = '';

-- 3. (Optional) Verify your data
-- SELECT * FROM npd_project_status;
