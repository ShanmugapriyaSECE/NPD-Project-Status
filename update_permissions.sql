-- Allow any authenticated user to insert projects
DROP POLICY IF EXISTS "Admins can insert projects" ON public.npd_project_status;
CREATE POLICY "Authenticated users can insert projects"
ON public.npd_project_status
FOR INSERT
TO authenticated
WITH CHECK (true);

-- Allow any authenticated user to update projects
DROP POLICY IF EXISTS "Admins can update projects" ON public.npd_project_status;
CREATE POLICY "Authenticated users can update projects"
ON public.npd_project_status
FOR UPDATE
TO authenticated
USING (true);

-- Allow any authenticated user to delete projects
DROP POLICY IF EXISTS "Admins can delete projects" ON public.npd_project_status;
CREATE POLICY "Authenticated users can delete projects"
ON public.npd_project_status
FOR DELETE
TO authenticated
USING (true);
