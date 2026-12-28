-- Only the owner's account may use the "Authenticated full access" policies, not any logged-in user.
-- A new table needs the same condition in its policy. If the owner's auth user is ever recreated,
-- its id changes: update it here with a new migration.
do $$
declare t text;
begin
  for t in select tablename from pg_policies where schemaname = 'public' and policyname = 'Authenticated full access' loop
    execute format('alter policy "Authenticated full access" on public.%I using ((select auth.uid()) = ''2d71d233-9b8f-4b9b-a744-45f671aa5126'') with check ((select auth.uid()) = ''2d71d233-9b8f-4b9b-a744-45f671aa5126'')', t);
  end loop;
end $$;
