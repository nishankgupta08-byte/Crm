# Database plan

This is the initial relational foundation, not the complete final schema. Add future modules through additive migrations.

## Core entities
- `organizations`: tenant / collective.
- `profiles`: application profile linked to Supabase Auth user.
- `organization_memberships`: user-to-organisation relationship and role.
- `contacts`: people and external contacts.
- `leads` and `lead_activities`: pipeline and follow-up history.
- `events` and `event_registrations`: programme and participation.
- `audit_logs`: traceable administrative changes.

## Planned modules
Add migrations for tags, consent records, invitations, committees, delegate allocations, attendance, memberships, community groups, teams, tasks, partners, budgets, expenses, message templates/preferences/logs, certificates and documents.

## Conventions
UUID primary keys; UTC `timestamptz`; `organization_id` on tenant-owned rows; foreign keys and indexes for common filters; explicit status constraints; RLS on every exposed table. Avoid duplicate authentication credentials or unnecessary personal data.

The first migration establishes tenant scoping and core tables. Review and extend policies before production launch.
