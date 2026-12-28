-- Revert grant_mcp_reader_net_worth_history
drop policy mcp_reader_select on snapshot_items;
revoke select on net_worth_history, snapshot_items from mcp_reader;
