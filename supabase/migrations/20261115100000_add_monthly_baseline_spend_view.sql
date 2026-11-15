-- Baseline vs discretionary spend per month, for finbase-mcp's baseline_spending tool.
-- Same rule as the dashboard's Monthly Outflows chart: a transaction is baseline when its category has
-- `categories.is_baseline`; everything else, including a transaction with no category, is discretionary.
-- Refunds are subtracted in the month and category they arrive in, like monthly_category_spend, so
-- baseline + discretionary equals monthly_summary.expense.
-- Summed here rather than in the tool: PostgREST caps a response at 1000 rows, and a per-category view
-- would pass that on a multi-year range.
create view monthly_baseline_spend with (security_invoker = true) as
select date_trunc('month', t.txn_date at time zone 'Asia/Jakarta')::date as month,
       cur.name as currency,
       coalesce(sum(case when tt.name = 'refund' then -t.amount else t.amount end)
                  filter (where c.is_baseline), 0) as baseline,
       coalesce(sum(case when tt.name = 'refund' then -t.amount else t.amount end)
                  filter (where not coalesce(c.is_baseline, false)), 0) as discretionary
from transactions t
join transaction_types tt on tt.id = t.transaction_type_id and tt.name in ('expense', 'refund')
join currencies cur       on cur.id = t.currency_id
left join categories c    on c.id = t.category_id
where t.status = 'approved'
group by 1, 2;

-- the tables it reads (transactions, transaction_types, currencies, categories) already have the
-- mcp_reader grants and policies from 20261029183308_mcp_reader_and_views.sql
grant select on monthly_baseline_spend to mcp_reader;
