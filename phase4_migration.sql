-- =============================================================================
-- Phase 4 Migration — Cash Book & Stock Book (Updated)
-- Zen Khata / Zenvyro Labs
--
-- Run this in Supabase SQL Editor (Database → SQL Editor → New query).
--
-- WARNING: This script drops existing cash_book_entries, stock_movements, and
-- stock_items tables to ensure clean recreation with the correct schema columns.
-- =============================================================================

-- Drop tables in order of dependency
drop table if exists public.stock_movements cascade;
drop table if exists public.stock_items cascade;
drop table if exists public.cash_book_entries cascade;

-- ── 1. cash_book_entries ─────────────────────────────────────────────────────

create table public.cash_book_entries (
  id              uuid            primary key default gen_random_uuid(),
  business_id     uuid            not null references public.businesses(id) on delete cascade,
  type            text            not null check (type in ('income', 'expense')),
  amount          numeric(14, 2)  not null check (amount > 0),
  category        text            not null,
  description     text,
  image_path      text,
  entry_date      date            not null default current_date,
  created_at      timestamptz     not null default now(),
  is_deleted      boolean         not null default false
);

create index cash_book_entries_business_id_idx on public.cash_book_entries (business_id);
create index cash_book_entries_entry_date_idx  on public.cash_book_entries (entry_date desc);

alter table public.cash_book_entries enable row level security;

create policy "cash_book_entries: owner full access"
  on public.cash_book_entries for all
  using (
    business_id in (
      select id from public.businesses where owner_id = auth.uid()
    )
  )
  with check (
    business_id in (
      select id from public.businesses where owner_id = auth.uid()
    )
  );

-- ── 2. stock_items ────────────────────────────────────────────────────────────

create table public.stock_items (
  id                   uuid            primary key default gen_random_uuid(),
  business_id          uuid            not null references public.businesses(id) on delete cascade,
  name                 text            not null,
  unit                 text            not null default 'pcs',
  opening_stock        numeric(14, 2)  not null default 0 check (opening_stock >= 0),
  current_stock        numeric(14, 2)  not null default 0,
  low_stock_threshold  numeric(14, 2)  not null default 0 check (low_stock_threshold >= 0),
  cost_price           numeric(14, 2),
  selling_price        numeric(14, 2),
  is_archived          boolean         not null default false,
  created_at           timestamptz     not null default now()
);

create index stock_items_business_id_idx on public.stock_items (business_id);

alter table public.stock_items enable row level security;

create policy "stock_items: owner full access"
  on public.stock_items for all
  using (
    business_id in (
      select id from public.businesses where owner_id = auth.uid()
    )
  )
  with check (
    business_id in (
      select id from public.businesses where owner_id = auth.uid()
    )
  );

-- ── 3. stock_movements ────────────────────────────────────────────────────────

create table public.stock_movements (
  id           uuid            primary key default gen_random_uuid(),
  business_id  uuid            not null references public.businesses(id) on delete cascade,
  item_id      uuid            not null references public.stock_items(id) on delete cascade,
  type         text            not null check (type in ('in', 'out')),
  quantity     numeric(14, 2)  not null check (quantity > 0),
  description  text,
  source       text            not null default 'manual',
  entry_date   date            not null default current_date,
  created_at   timestamptz     not null default now(),
  is_deleted   boolean         not null default false
);

create index stock_movements_item_id_idx   on public.stock_movements (item_id);
create index stock_movements_entry_date_idx on public.stock_movements (entry_date desc);

alter table public.stock_movements enable row level security;

create policy "stock_movements: owner full access"
  on public.stock_movements for all
  using (
    business_id in (
      select id from public.businesses where owner_id = auth.uid()
    )
  )
  with check (
    business_id in (
      select id from public.businesses where owner_id = auth.uid()
    )
  );
