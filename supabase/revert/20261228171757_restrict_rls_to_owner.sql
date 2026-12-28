do $$
declare t text;
begin
  for t in select tablename from pg_policies where schemaname = 'public' and policyname = 'Authenticated full access' loop
    execute format('alter policy "Authenticated full access" on public.%I using ((select auth.role()) = ''authenticated'') with check ((select auth.role()) = ''authenticated'')', t);
  end loop;
end $$;
