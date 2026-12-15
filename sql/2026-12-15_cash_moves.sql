-- الخزنة: الحركات اليدوية (رصيد افتتاحي، مصروفات، مسحوبات المالك، سداد موردين، تسوية جرد...)
-- الوارد والمنصرف التلقائي (مقدمات، أقساط، شراء أجهزة العقود) بيتحسب في التطبيق من الجداول الموجودة.
create table if not exists public.cash_moves (
  id uuid primary key default gen_random_uuid(),
  d date not null,
  dir text not null check (dir in ('in','out')),
  cat text not null,
  amount numeric(12,2) not null check (amount > 0),
  note text,
  created_at timestamptz not null default now()
);
create index if not exists cash_moves_d_idx on public.cash_moves (d);
alter table public.cash_moves enable row level security;
drop policy if exists "admin all" on public.cash_moves;
create policy "admin all" on public.cash_moves for all
  using ((select is_admin())) with check ((select is_admin()));
