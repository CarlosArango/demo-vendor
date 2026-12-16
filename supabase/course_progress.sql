-- Demo Training Portal: course progress per vendor user.
-- Run once in Supabase > SQL Editor. Each user can only see and change their own rows (RLS).
create table if not exists public.course_progress (
  user_id      uuid not null default auth.uid() references auth.users (id) on delete cascade,
  course_id    text not null,
  module_id    text not null,
  completed_at timestamptz not null default now(),
  primary key (user_id, course_id, module_id)
);

alter table public.course_progress enable row level security;

-- Newer Supabase projects do not grant table access to the API roles by default.
grant select, insert, delete on public.course_progress to authenticated;

create policy "read own progress"   on public.course_progress for select to authenticated using ((select auth.uid()) = user_id);
create policy "insert own progress" on public.course_progress for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "delete own progress" on public.course_progress for delete to authenticated using ((select auth.uid()) = user_id);
