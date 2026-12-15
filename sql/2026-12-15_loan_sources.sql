-- مصادر التمويل: بتتضاف من زرار "إضافة مصدر" في صفحة التمويل، والسلفة بتختار منها.
create table if not exists public.loan_sources (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  created_at timestamptz not null default now()
);
alter table public.loan_sources enable row level security;
drop policy if exists "admin all" on public.loan_sources;
create policy "admin all" on public.loan_sources for all
  using ((select is_admin())) with check ((select is_admin()));

alter table public.loans
  add column if not exists source_id uuid references public.loan_sources(id) on delete restrict,
  alter column src drop not null;
create index if not exists loans_source_idx on public.loans (source_id);
