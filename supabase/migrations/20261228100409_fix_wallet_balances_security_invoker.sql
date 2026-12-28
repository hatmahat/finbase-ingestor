-- 20261101090000 redefined wallet_balances with `create or replace view` and no options, which clears
-- security_invoker. Without it the view runs as its owner and bypasses RLS. Set it again, so a database
-- built from these migrations is protected. A no-op where it is already set.
-- Any later `create or replace view` must say `with (security_invoker = true)`.
alter view wallet_balances set (security_invoker = true);
