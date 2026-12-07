-- Run only in a NEW dedicated genealogy project. No real family data is seeded.
begin;
create table public.gp_access(user_id uuid primary key references auth.users(id) on delete cascade, role text not null check(role in ('admin','member')));
create table public.gp_people(id uuid primary key default gen_random_uuid(),full_name text not null check(length(trim(full_name)) between 1 and 150),branch text check(length(branch)<=100),generation integer check(generation between 1 and 100),gender text not null default 'unknown' check(gender in ('unknown','male','female','other')),birth_date date,death_date date,father_id uuid references public.gp_people(id),mother_id uuid references public.gp_people(id),notes text check(length(notes)<=4000),check(death_date is null or birth_date is null or death_date>=birth_date),check(father_id is distinct from id and mother_id is distinct from id),check(father_id is null or mother_id is null or father_id<>mother_id));
create table public.gp_events(id uuid primary key default gen_random_uuid(),title text not null check(length(trim(title)) between 1 and 150),event_date date not null,notes text check(length(notes)<=2000));
alter table public.gp_access enable row level security;
alter table public.gp_people enable row level security;
alter table public.gp_events enable row level security;
revoke all on public.gp_access,public.gp_people,public.gp_events from anon,authenticated;
grant select on public.gp_access to authenticated;
grant select,insert,update on public.gp_people to authenticated;
grant select,insert on public.gp_events to authenticated;
create policy own_access on public.gp_access for select to authenticated using(user_id=(select auth.uid()));
create policy approved_people_read on public.gp_people for select to authenticated using(exists(select 1 from public.gp_access a where a.user_id=(select auth.uid())));
create policy admin_people_insert on public.gp_people for insert to authenticated with check(exists(select 1 from public.gp_access a where a.user_id=(select auth.uid()) and a.role='admin'));
create policy admin_people_update on public.gp_people for update to authenticated using(exists(select 1 from public.gp_access a where a.user_id=(select auth.uid()) and a.role='admin')) with check(exists(select 1 from public.gp_access a where a.user_id=(select auth.uid()) and a.role='admin'));
create policy approved_events_read on public.gp_events for select to authenticated using(exists(select 1 from public.gp_access a where a.user_id=(select auth.uid())));
create policy admin_events_insert on public.gp_events for insert to authenticated with check(exists(select 1 from public.gp_access a where a.user_id=(select auth.uid()) and a.role='admin'));
create function public.gp_check_ancestry() returns trigger language plpgsql security invoker set search_path='' as $$
begin
  perform pg_advisory_xact_lock(8832941);
  if exists(with recursive ancestors(id) as (
    select unnest(array[new.father_id,new.mother_id])
    union
    select unnest(array[p.father_id,p.mother_id]) from public.gp_people p join ancestors a on p.id=a.id
  ) select 1 from ancestors where id=new.id) then raise exception 'Quan hệ tổ tiên tạo vòng lặp'; end if;
  return new;
end;
$$;
revoke execute on function public.gp_check_ancestry() from public,anon,authenticated;
create trigger gp_ancestry_guard before insert or update of father_id,mother_id on public.gp_people for each row execute function public.gp_check_ancestry();
commit;
-- Create users via Authentication dashboard. Grant admin only to a verified UUID:
-- insert into public.gp_access(user_id,role) values ('<verified-auth-user-uuid>','admin');
-- Never store actual credentials, private family records or secret API keys in GitHub.
