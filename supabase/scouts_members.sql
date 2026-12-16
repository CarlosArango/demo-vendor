-- Demo Training Portal: members "pushed" by Scouts at registration (simulates Respect in Sport).
-- Run once in Supabase > SQL Editor. FAKE data only.
create table if not exists public.scouts_members (
  membership_number text primary key,          -- must be exactly csm_consumer.u_membership_number
  full_name         text not null,
  email             text,
  pushed_at         timestamptz not null default now()
);
alter table public.scouts_members enable row level security;
grant select on public.scouts_members to authenticated;
-- Demo only: any signed-in user can read the list (fake data). A real vendor would not expose this.
create policy "signed-in can read members" on public.scouts_members for select to authenticated using (true);

-- Add your test member (same number as in ServiceNow csm_consumer.u_membership_number):
insert into public.scouts_members (membership_number, full_name, email)
values ('1234567', 'Alex Sample', 'alex.sample@example.com')
on conflict (membership_number) do nothing;
