-- ربط السلفة بعقد أو أكتر من عقود العملاء (اختياري)
alter table public.loans add column if not exists contract_ids uuid[] not null default '{}';
