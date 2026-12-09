-- Already applied to the existing carsale project. For fresh projects only.
create table public.vehicles(id uuid primary key default gen_random_uuid(),make text not null,model text not null,year integer not null check(year between 1900 and 2100),price numeric not null check(price>=0),mileage integer not null check(mileage>=0),transmission text not null,fuel text not null,body text not null,description text not null default '',image_url text,status text not null default 'draft' check(status in ('draft','available','sold')),created_at timestamptz default now());
create table public.enquiries(id uuid primary key default gen_random_uuid(),vehicle_id uuid references public.vehicles(id) on delete set null,name text not null check(char_length(name) between 2 and 100),email text not null check(char_length(email) between 3 and 254),phone text check(char_length(phone)<=40),kind text not null check(kind in ('general','test drive','finance','trade-in')),message text not null check(char_length(message) between 1 and 2000),created_at timestamptz default now());
alter table public.vehicles enable row level security;
alter table public.enquiries enable row level security;
revoke all on public.vehicles,public.enquiries from anon,authenticated;
grant select on public.vehicles to anon,authenticated;
grant insert,update,delete on public.vehicles to authenticated;
grant insert(vehicle_id,name,email,phone,kind,message) on public.enquiries to anon,authenticated;
grant select on public.enquiries to authenticated;
create policy public_stock on public.vehicles for select to anon,authenticated using(status='available');
create policy staff_stock on public.vehicles for all to authenticated using((select auth.jwt()->'app_metadata'->>'role')='dealer_admin') with check((select auth.jwt()->'app_metadata'->>'role')='dealer_admin');
create policy submit_enquiry on public.enquiries for insert to anon,authenticated with check(true);
create policy staff_enquiries on public.enquiries for select to authenticated using((select auth.jwt()->'app_metadata'->>'role')='dealer_admin');
