-- Tighten visibility for student accounts before connecting real student data.
-- Staff may access operational records; students see only their own registrations
-- and events explicitly published for their organisation.

drop policy if exists "members can view memberships" on public.organization_memberships;
create policy "staff can view organisation memberships" on public.organization_memberships
for select to authenticated
using (public.has_org_role(organization_id, array['owner','admin','programme_lead','team_member']));
create policy "students can view own membership" on public.organization_memberships
for select to authenticated
using (user_id = (select auth.uid()));

drop policy if exists "members can view contacts" on public.contacts;
create policy "staff can view contacts" on public.contacts
for select to authenticated
using (public.has_org_role(organization_id, array['owner','admin','programme_lead','team_member']));

drop policy if exists "members can view leads" on public.leads;
create policy "staff can view leads" on public.leads
for select to authenticated
using (public.has_org_role(organization_id, array['owner','admin','programme_lead','team_member']));

drop policy if exists "members can view lead activities" on public.lead_activities;
create policy "staff can view lead activities" on public.lead_activities
for select to authenticated
using (public.has_org_role(organization_id, array['owner','admin','programme_lead','team_member']));

drop policy if exists "members can view events" on public.events;
create policy "staff can view all events" on public.events
for select to authenticated
using (public.has_org_role(organization_id, array['owner','admin','programme_lead','team_member']));
create policy "students can view published events" on public.events
for select to authenticated
using (
  status = 'published'
  and public.is_org_member(organization_id)
  and exists (
    select 1 from public.organization_memberships m
    where m.organization_id = events.organization_id
      and m.user_id = (select auth.uid())
      and m.status = 'active'
      and m.role = 'student'
  )
);

drop policy if exists "members can view event registrations" on public.event_registrations;
create policy "staff can view event registrations" on public.event_registrations
for select to authenticated
using (public.has_org_role(organization_id, array['owner','admin','programme_lead']));
create policy "students can view own event registrations" on public.event_registrations
for select to authenticated
using (user_id = (select auth.uid()));

-- Audit records should be written by trusted server-side workflows, not arbitrary clients.
drop policy if exists "admins can add audit logs" on public.audit_logs;
