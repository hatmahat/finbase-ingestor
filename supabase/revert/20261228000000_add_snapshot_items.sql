-- Revert add_snapshot_items (all snapshots are lost, so `make backup` first)
drop view net_worth_history;
drop table snapshot_items;
