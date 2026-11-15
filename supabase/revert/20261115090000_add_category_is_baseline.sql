-- Revert add_category_is_baseline: drop the flag (any ticked categories are lost, so `make backup` first if you tagged many)
alter table categories drop column is_baseline;
