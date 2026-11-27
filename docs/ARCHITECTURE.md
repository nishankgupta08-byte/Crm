# Architecture

## System shape
A modular monorepo with two independently deployable React applications and one dedicated Supabase backend.

```text
apps/
  admin/       Internal CRM
  portal/      Invite-only student portal
packages/
  ui/          Shared visual primitives (extract after UI stabilises)
supabase/
  migrations/  Versioned Postgres schema and policies
docs/
```

## Runtime
- Frontend: React + TypeScript + Vite.
- Styling: CSS design tokens and component styles.
- Backend: Supabase Postgres, Auth, Storage and Edge Functions.
- Hosting: independent Vercel projects or equivalent static hosting.
- Repository: this repository only.

## Trust boundaries
1. Browser clients use only the Supabase publishable/anon key.
2. Postgres Row Level Security is the authoritative data access boundary.
3. Invitation issuance and redemption requiring privileged operations run server-side.
4. Service-role/secret keys remain in Edge Function secrets or a trusted server environment.
5. External messaging providers are called server-side and respect consent/opt-out state.

## Data flow
Admin and portal clients authenticate against the dedicated Supabase Auth tenant. User identity maps to a profile and organisation membership. Each data query is scoped by RLS; privileged workflows are implemented as narrowly scoped server functions and recorded in the audit log.

## Environments
Create separate Supabase staging and production projects. Use separate Vercel deployments and environment variables. Local development uses `.env.local`, which is ignored by Git. Never copy credentials from the existing Youthinity website project.

## Deployment split
Admin and portal have independent Vercel projects and configurable hostnames. Domain choice remains open.
