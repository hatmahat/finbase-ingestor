-- Let finbase-mcp's net_worth_history tool read the history. The view is security_invoker, so mcp_reader
-- needs SELECT and a policy on snapshot_items too. Read only, like its other grants.
grant select on net_worth_history, snapshot_items to mcp_reader;
create policy mcp_reader_select on snapshot_items for select to mcp_reader using (true);
