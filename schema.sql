-- Starter schema for Supabase. Review and add RLS/RPC before real use.
create extension if not exists pgcrypto;
create table public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 full_name text not null,
 role text not null check (role in ('owner','sr')),
 sr_code text unique
);
create table public.categories (id uuid primary key default gen_random_uuid(), name text not null unique);
create table public.products (
 id uuid primary key default gen_random_uuid(),
 category_id uuid references public.categories(id),
 name text not null,
 purchase_price numeric(12,2) not null check(purchase_price>=0),
 lock_price numeric(12,2) not null check(lock_price>=purchase_price),
 sale_price numeric(12,2) not null check(sale_price>=lock_price),
 good_stock integer not null default 0 check(good_stock>=0),
 damaged_stock integer not null default 0 check(damaged_stock>=0)
);
create table public.customers (
 id uuid primary key default gen_random_uuid(), shop_name text not null, phone text, address text
);
create table public.orders (
 id uuid primary key default gen_random_uuid(),
 customer_id uuid not null references public.customers(id),
 sr_id uuid not null references public.profiles(id),
 status text not null default 'pending' check(status in ('pending','approved','rejected','delivered','returned')),
 total numeric(12,2) not null default 0,
 cash_paid numeric(12,2) not null default 0,
 due numeric(12,2) not null default 0,
 created_at timestamptz not null default now()
);
create table public.order_items (
 id uuid primary key default gen_random_uuid(), order_id uuid not null references public.orders(id) on delete cascade,
 product_id uuid not null references public.products(id), quantity integer not null check(quantity>0),
 unit_price numeric(12,2) not null check(unit_price>=0),
 purchase_price_snapshot numeric(12,2) not null check(purchase_price_snapshot>=0)
);
create table public.customer_payments (
 id uuid primary key default gen_random_uuid(), customer_id uuid not null references public.customers(id),
 sr_id uuid not null references public.profiles(id), amount numeric(12,2) not null check(amount>0),
 note text, created_at timestamptz not null default now()
);
create table public.product_returns (
 id uuid primary key default gen_random_uuid(), order_id uuid not null references public.orders(id),
 product_id uuid not null references public.products(id), quantity integer not null check(quantity>0),
 condition text not null check(condition in ('good','damaged')), reason text, created_at timestamptz not null default now()
);
-- Before production: enable RLS on every table; write owner/SR policies;
-- use transactional SECURITY DEFINER RPCs for order creation/cancellation/returns.
-- Validate price >= lock_price server-side, decrement stock atomically at order creation,
-- restore on cancellation, and scope SR rows to auth.uid() = sr_id.
