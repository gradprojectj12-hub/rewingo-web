-- Run this in Supabase SQL Editor: https://supabase.com/dashboard/project/YOUR_PROJECT/sql

-- 1. Profiles table (extends auth.users)
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  first_name text not null,
  last_name text not null,
  email text not null,
  age int not null default 0,
  points int not null default 120,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- 2. Login logs (admin sees who signed in)
create table if not exists public.login_logs (
  id bigserial primary key,
  user_id uuid references auth.users(id),
  email text,
  user_name text,
  device_info text,
  created_at timestamptz default now()
);

-- 3. Admins table (who can access admin panel)
create table if not exists public.admins (
  id uuid primary key references auth.users(id) on delete cascade,
  email text not null,
  name text not null default 'Admin',
  is_active boolean default true,
  created_at timestamptz default now(),
  last_login timestamptz
);

-- Enable RLS
alter table public.profiles enable row level security;
alter table public.login_logs enable row level security;
alter table public.admins enable row level security;

-- Profiles: users can read/update own; admins can read/update/delete all
create policy "Users can read own profile" on public.profiles for select using (auth.uid() = id);
create policy "Users can insert own profile" on public.profiles for insert with check (auth.uid() = id);
create policy "Users can update own profile" on public.profiles for update using (auth.uid() = id);
create policy "Admins can read all profiles" on public.profiles for select using (
  exists (select 1 from public.admins where id = auth.uid() and is_active = true)
);
create policy "Admins can update all profiles" on public.profiles for update using (
  exists (select 1 from public.admins where id = auth.uid() and is_active = true)
);
create policy "Admins can delete profiles" on public.profiles for delete using (
  exists (select 1 from public.admins where id = auth.uid() and is_active = true)
);

-- Login logs: users can insert (log their login), admins read all
create policy "Users can insert own login log" on public.login_logs for insert with check (auth.uid() = user_id);
create policy "Admins can read login logs" on public.login_logs for select using (
  exists (select 1 from public.admins where id = auth.uid() and is_active = true)
);

-- Admins: only admins can read
create policy "Admins can read admins" on public.admins for select using (
  exists (select 1 from public.admins where id = auth.uid())
);
create policy "Admins can update last_login" on public.admins for update using (
  auth.uid() = id
);

-- Function to create profile on signup
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, first_name, last_name, email, age, points)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'first_name', ''),
    coalesce(new.raw_user_meta_data->>'last_name', ''),
    new.email,
    coalesce((new.raw_user_meta_data->>'age')::int, 0),
    120
  );
  return new;
end;
$$ language plpgsql security definer;

-- Trigger: create profile when user signs up (optional - we also insert manually from app)
-- drop trigger if exists on_auth_user_created on auth.users;
-- create trigger on_auth_user_created
--   after insert on auth.users
--   for each row execute procedure public.handle_new_user();
