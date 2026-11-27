-- Youthinity CRM core schema. Apply only to the dedicated CRM Supabase project.
create extension if not exists pgcrypto;

create table public.organizations (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique,
  created_at timestamptz not null default now()
);

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  email text,
  avatar_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.organization_memberships (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  role text not null check (role in ('owner','admin','programme_lead','team_member','student')),
  status text not null default 'active' check (status in ('invited','active','suspended')),
  created_at timestamptz not null default now(),
  unique (organization_id, user_id)
);

create table public.contacts (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  full_name text not null,
  email text,
  phone text,
  source text,
  notes text,
  created_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.leads (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  contact_id uuid references public.contacts(id) on delete set null,
  title text not null,
  stage text not null default 'new' check (stage in ('new','contacted','qualified','converted','closed_lost')),
  source text,
  owner_id uuid references public.profiles(id) on delete set null,
  next_follow_up_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.lead_activities (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  lead_id uuid not null references public.leads(id) on delete cascade,
  activity_type text not null,
  description text not null,
  created_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now()
);

create table public.events (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  title text not null,
  description text,
  event_type text not null default 'general',
  status text not null default 'draft' check (status in ('draft','published','completed','cancelled')),
  starts_at timestamptz,
  ends_at timestamptz,
  capacity integer check (capacity is null or capacity >= 0),
  created_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.event_registrations (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  event_id uuid not null references public.events(id) on delete cascade,
  user_id uuid references public.profiles(id) on delete set null,
  contact_id uuid references public.contacts(id) on delete set null,
  status text not null default 'pending' check (status in ('pending','approved','waitlisted','cancelled','attended')),
  created_at timestamptz not null default now(),
  check (user_id is not null or contact_id is not null)
);

create table public.audit_logs (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  actor_id uuid references public.profiles(id) on delete set null,
  action text not null,
  entity_type text not null,
  entity_id uuid,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index memberships_user_org_idx on public.organization_memberships(user_id, organization_id);
create index contacts_org_created_idx on public.contacts(organization_id, created_at desc);
create index leads_org_stage_idx on public.leads(organization_id, stage);
create index events_org_start_idx on public.events(organization_id, starts_at);
create index registrations_event_idx on public.event_registrations(event_id, status);
create index audit_org_created_idx on public.audit_logs(organization_id, created_at desc);

-- Security-definer helpers avoid recursive membership-table RLS evaluation.
create or replace function public.is_org_member(target_org uuid)
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.organization_memberships m
    where m.organization_id = target_org
      and m.user_id = (select auth.uid())
      and m.status = 'active'
  );
$$;

create or replace function public.has_org_role(target_org uuid, allowed_roles text[])
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.organization_memberships m
    where m.organization_id = target_org
      and m.user_id = (select auth.uid())
      and m.status = 'active'
      and m.role = any(allowed_roles)
  );
$$;

revoke all on function public.is_org_member(uuid) from public;
revoke all on function public.has_org_role(uuid, text[]) from public;
grant execute on function public.is_org_member(uuid) to authenticated;
grant execute on function public.has_org_role(uuid, text[]) to authenticated;

alter table public.organizations enable row level security;
alter table public.profiles enable row level security;
alter table public.organization_memberships enable row level security;
alter table public.contacts enable row level security;
alter table public.leads enable row level security;
alter table public.lead_activities enable row level security;
alter table public.events enable row level security;
alter table public.event_registrations enable row level security;
alter table public.audit_logs enable row level security;

create policy "members can view their organizations" on public.organizations
for select to authenticated using (public.is_org_member(id));

create policy "users can view own profile" on public.profiles
for select to authenticated using (id = (select auth.uid()));
create policy "users can update own profile" on public.profiles
for update to authenticated using (id = (select auth.uid()))
with check (id = (select auth.uid()));

create policy "members can view memberships" on public.organization_memberships
for select to authenticated using (public.is_org_member(organization_id));
create policy "admins can manage memberships" on public.organization_memberships
for all to authenticated using (public.has_org_role(organization_id, array['owner','admin']))
with check (public.has_org_role(organization_id, array['owner','admin']));

create policy "members can view contacts" on public.contacts
for select to authenticated using (public.is_org_member(organization_id));
create policy "team can create contacts" on public.contacts
for insert to authenticated with check (public.has_org_role(organization_id, array['owner','admin','programme_lead','team_member']));
create policy "team can update contacts" on public.contacts
for update to authenticated using (public.has_org_role(organization_id, array['owner','admin','programme_lead','team_member']))
with check (public.has_org_role(organization_id, array['owner','admin','programme_lead','team_member']));
create policy "admins can delete contacts" on public.contacts
for delete to authenticated using (public.has_org_role(organization_id, array['owner','admin']));

create policy "members can view leads" on public.leads
for select to authenticated using (public.is_org_member(organization_id));
create policy "team can manage leads" on public.leads
for all to authenticated using (public.has_org_role(organization_id, array['owner','admin','programme_lead','team_member']))
with check (public.has_org_role(organization_id, array['owner','admin','programme_lead','team_member']));

create policy "members can view lead activities" on public.lead_activities
for select to authenticated using (public.is_org_member(organization_id));
create policy "team can add lead activities" on public.lead_activities
for insert to authenticated with check (public.has_org_role(organization_id, array['owner','admin','programme_lead','team_member']));

create policy "members can view events" on public.events
for select to authenticated using (public.is_org_member(organization_id));
create policy "event managers can manage events" on public.events
for all to authenticated using (public.has_org_role(organization_id, array['owner','admin','programme_lead']))
with check (public.has_org_role(organization_id, array['owner','admin','programme_lead']));

create policy "members can view event registrations" on public.event_registrations
for select to authenticated using (public.is_org_member(organization_id));
create policy "event managers can manage registrations" on public.event_registrations
for all to authenticated using (public.has_org_role(organization_id, array['owner','admin','programme_lead']))
with check (public.has_org_role(organization_id, array['owner','admin','programme_lead']));

create policy "admins can view audit logs" on public.audit_logs
for select to authenticated using (public.has_org_role(organization_id, array['owner','admin']));
create policy "admins can add audit logs" on public.audit_logs
for insert to authenticated with check (public.has_org_role(organization_id, array['owner','admin']));

-- Invitation issuance and redemption must be implemented server-side before onboarding students.
