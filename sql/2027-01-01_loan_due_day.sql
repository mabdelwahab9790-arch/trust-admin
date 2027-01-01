-- يوم استحقاق قسط السلفة في الشهر (اختياري)
alter table public.loans add column if not exists due_day smallint check (due_day between 1 and 31);
