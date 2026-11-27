# Youthinity CRM

An independent operations platform for Youthinity: a private admin CRM and an invite-only student portal.

> **Status:** Milestone 1 foundation. This repository is intentionally independent from the existing Youthinity website and its Supabase project.

## Product direction

- **Admin workspace:** people, leads, events, MUN operations, community, team, tasks, partners, finance, communications, certificates and analytics.
- **Student portal:** invited students can manage their profiles, discover events and opportunities, submit applications, view memberships and access certificates.
- **Design:** Frost — premium glass surfaces, clear typography, cool blue accents and restrained motion.
- **Access:** invite-only student registration; no public self-sign-up.

## Architecture

- `apps/admin` — internal CRM workspace
- `apps/portal` — student-facing portal
- `packages/ui` — shared UI components
- `supabase/migrations` — database schema and access policies
- `docs/` — product, architecture and security documentation

The applications use a shared Supabase backend **dedicated to this CRM**, not the existing Youthinity website backend.

## Requirements

- Node.js 20.19+ or 22.12+
- pnpm 9+

## Getting started

```bash
pnpm install
pnpm dev:admin
```

In another terminal:

```bash
pnpm dev:portal
```

Admin runs on `http://localhost:5173`; portal runs on `http://localhost:5174`.

Copy `.env.example` to `.env.local` and add the dedicated Supabase project URL and anon/publishable key when the project is ready. The UI can be explored without credentials; authenticated data features will be wired in a later milestone.

## Useful commands

```bash
pnpm build
pnpm typecheck
pnpm lint
```

## Security baseline

- Never put a Supabase service-role/secret key in browser code.
- Enable Row Level Security on every exposed table.
- Student access is invitation-controlled and organization-scoped.
- Keep secrets in local environment files or deployment secret stores; never commit them.
- Review `docs/SECURITY.md` before connecting production data.

## Project documents

- [Product requirements](docs/PRD.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Database plan](docs/DATABASE.md)
- [Security model](docs/SECURITY.md)
- [Milestones](docs/ROADMAP.md)
