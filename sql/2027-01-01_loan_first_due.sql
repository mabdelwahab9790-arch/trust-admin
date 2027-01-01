-- تاريخ أول قسط محسوب من "تاريخ القسط الجاي" اللي بيكتبه المستخدم (اختياري)
alter table public.loans add column if not exists first_due date;
