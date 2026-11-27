-- Harden helper functions and explicitly grant Data API table privileges.
-- Supabase's newer projects do not automatically expose newly created tables.
-- Keep this helper schema out of the Data API exposed schema list.

create schema if not exists private;
revoke all on schema private from public, anon;
grant usage on schema private to authenticated;

create or replace function private.is_org_member(target_org uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select (select auth.uid()) is not null
    and exists (
      select 1
      from public.organization_memberships m
      where m.organization_id = target_org
        and m.user_id = (select auth.uid())
        and m.status = 'active'
    );
$$;

create or replace function private.has_org_role(target_org uuid, allowed_roles text[])
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select (select auth.uid()) is not null
    and exists (
      select 1
      from public.organization_memberships m
      where m.organization_id = target_org
        and m.user_id = (select auth.uid())
        and m.status = 'active'
        and m.role = any(allowed_roles)
    );
$$;

revoke all on function private.is_org_member(uuid) from public, anon;
revoke all on function private.has_org_role(uuid, text[]) from public, anon;
grant execute on function private.is_org_member(uuid) to authenticated;
grant execute on function private.has_org_role(uuid, text[]) to authenticated;

-- Repoint policies to private helpers, then remove the exposed public helpers.
drop policy if exists "members can view their organizations" on public.organizations;
create policy "members can view their organizations" on public.organizations
for select to authenticated using ((select private.is_org_member(id)));

drop policy if exists "admins can manage memberships" on public.organization_memberships;
create policy "admins can manage memberships" on public.organization_memberships
for all to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin'])))
with check ((select private.has_org_role(organization_id, array['owner','admin'])));

drop policy if exists "members can view memberships in their organizations" on public.organization_memberships;
drop policy if exists "staff can view memberships in their organizations" on public.organization_memberships;
drop policy if exists "staff can view organisation memberships" on public.organization_memberships;
create policy "staff can view organisation memberships" on public.organization_memberships
for select to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin','programme_lead','team_member'])));

drop policy if exists "staff can view contacts" on public.contacts;
create policy "staff can view contacts" on public.contacts
for select to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin','programme_lead','team_member'])));

drop policy if exists "team can create contacts" on public.contacts;
create policy "team can create contacts" on public.contacts
for insert to authenticated
with check ((select private.has_org_role(organization_id, array['owner','admin','programme_lead','team_member'])));

drop policy if exists "team can update contacts" on public.contacts;
create policy "team can update contacts" on public.contacts
for update to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin','programme_lead','team_member'])))
with check ((select private.has_org_role(organization_id, array['owner','admin','programme_lead','team_member'])));

drop policy if exists "admins can delete contacts" on public.contacts;
create policy "admins can delete contacts" on public.contacts
for delete to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin'])));

drop policy if exists "staff can view leads" on public.leads;
create policy "staff can view leads" on public.leads
for select to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin','programme_lead','team_member'])));

drop policy if exists "team can manage leads" on public.leads;
create policy "team can manage leads" on public.leads
for all to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin','programme_lead','team_member'])))
with check ((select private.has_org_role(organization_id, array['owner','admin','programme_lead','team_member'])));

drop policy if exists "staff can view lead activities" on public.lead_activities;
create policy "staff can view lead activities" on public.lead_activities
for select to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin','programme_lead','team_member'])));

drop policy if exists "team can add lead activities" on public.lead_activities;
create policy "team can add lead activities" on public.lead_activities
for insert to authenticated
with check ((select private.has_org_role(organization_id, array['owner','admin','programme_lead','team_member'])));

drop policy if exists "staff can view all events" on public.events;
create policy "staff can view all events" on public.events
for select to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin','programme_lead','team_member'])));

drop policy if exists "students can view published events" on public.events;
create policy "students can view published events" on public.events
for select to authenticated
using (
  status = 'published'
  and (select private.is_org_member(organization_id))
  and exists (
    select 1 from public.organization_memberships m
    where m.organization_id = events.organization_id
      and m.user_id = (select auth.uid())
      and m.status = 'active'
      and m.role = 'student'
  )
);

drop policy if exists "event managers can manage events" on public.events;
create policy "event managers can manage events" on public.events
for all to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin','programme_lead'])))
with check ((select private.has_org_role(organization_id, array['owner','admin','programme_lead'])));

drop policy if exists "staff can view event registrations" on public.event_registrations;
create policy "staff can view event registrations" on public.event_registrations
for select to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin','programme_lead'])));

drop policy if exists "event managers can manage registrations" on public.event_registrations;
create policy "event managers can manage registrations" on public.event_registrations
for all to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin','programme_lead'])))
with check ((select private.has_org_role(organization_id, array['owner','admin','programme_lead'])));

drop policy if exists "admins can view audit logs" on public.audit_logs;
create policy "admins can view audit logs" on public.audit_logs
for select to authenticated
using ((select private.has_org_role(organization_id, array['owner','admin'])));

drop function if exists public.is_org_member(uuid);
drop function if exists public.has_org_role(uuid, text[]);

-- Explicit grants are required for Data API access on newer Supabase projects.
grant usage on schema public to authenticated;
revoke all on table
  public.organizations,
  public.profiles,
  public.organization_memberships,
  public.contacts,
  public.leads,
  public.lead_activities,
  public.events,
  public.event_registrations,
  public.audit_logs
from anon, authenticated;

grant select on public.organizations to authenticated;
grant select, update on public.profiles to authenticated;
grant select, insert, update, delete on public.organization_memberships to authenticated;
grant select, insert, update, delete on public.contacts to authenticated;
grant select, insert, update, delete on public.leads to authenticated;
grant select, insert on public.lead_activities to authenticated;
grant select, insert, update, delete on public.events to authenticated;
grant select, insert, update, delete on public.event_registrations to authenticated;
grant select on public.audit_logs to authenticated;
