-- التمويل: كل سلفة (كارت، كونتكت، فاليو، شخص...) بتتسجل مرة واحدة هنا.
create table if not exists public.loans (
  id uuid primary key default gen_random_uuid(),
  no text,
  src text not null,
  lender text,
  d date not null,
  amount numeric(12,2) not null check (amount > 0),
  monthly numeric(12,2) check (monthly >= 0),
  months int check (months > 0),
  paid_before numeric(12,2) not null default 0 check (paid_before >= 0),
  note text,
  created_at timestamptz not null default now()
);
alter table public.loans enable row level security;
drop policy if exists "admin all" on public.loans;
create policy "admin all" on public.loans for all
  using ((select is_admin())) with check ((select is_admin()));

-- ربط حركات الخزنة بالسلفة + الرسوم/الفايدة في خانة لوحدها
alter table public.cash_moves
  add column if not exists loan_id uuid references public.loans(id) on delete restrict,
  add column if not exists fee numeric(12,2) not null default 0 check (fee >= 0);
create index if not exists cash_moves_loan_idx on public.cash_moves (loan_id);
