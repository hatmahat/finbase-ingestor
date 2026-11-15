-- Flag the categories that count as "baseline" spend: the cost of living you can't easily skip
-- (rent, utilities, groceries, insurance, tax...). The dashboard's Monthly Outflows chart stacks
-- baseline vs discretionary by this flag and draws the average baseline per month.
-- New categories start as not baseline, so they can't inflate the baseline until you tick them.
alter table categories add column is_baseline boolean not null default false;

-- Tag categories by ticking `is_baseline` in the Supabase table editor, or with SQL:
--   update categories set is_baseline = true where name in ('Rent', 'Electricity');
--   update categories set is_baseline = false where name = 'Date';
--
-- A starting set, left commented out because which categories are baseline is your call (and the
-- names below are from the original seed; yours may differ). Review it, then uncomment before pushing:
-- update categories set is_baseline = true
-- where name in (
--     'Rent', 'Electricity', 'Water', 'Internet', 'Groceries',
--     'Cellphone', 'Telephone', 'Laundry',
--     'Doctor', 'Medication', 'Health Insurance', 'Life Insurance',
--     'Public Transport', 'Income Tax', 'Vehicle Tax', 'Bank Fees'
-- );
