# Security and privacy baseline

## Required controls
- Use a dedicated Supabase project for this CRM.
- Enable RLS on all tables exposed through the Data API.
- Deny access by default; add narrowly scoped policies for each role and operation.
- Derive identity from `auth.uid()`; never treat user-editable metadata as an authorisation source.
- Keep service-role and secret keys server-side only.
- Restrict invitation creation to authorised staff; validate invite tokens server-side, expire them and make redemption single-use.
- Scope records by organisation and verify membership on every data access.
- Keep finance, private notes, audit logs and administrative settings restricted.
- Validate user input server-side and use database constraints.
- Rate-limit invitation and authentication workflows.
- Log privileged actions without copying unnecessary personal information into logs.
- Use private storage buckets and signed URLs for private documents.
- Respect communication preferences and unsubscribe requests.
- Use staging data for tests; do not use real student data in development.

## Student privacy
Collect only information needed for a defined Youthinity programme. Explain why data is collected, who can access it and how long it is retained. Provide a contact for correction/deletion requests and document retention exceptions. Obtain appropriate consent for communications and media use.

## Launch checklist
- [ ] Review every RLS policy with positive and negative tests.
- [ ] Confirm invite-only registration cannot be bypassed.
- [ ] Verify a student cannot access another student's records.
- [ ] Verify cross-organisation access is denied.
- [ ] Verify finance and admin-only tables are inaccessible to students.
- [ ] Check logs and browser bundles for leaked secrets.
- [ ] Configure backups, recovery and incident contacts.
- [ ] Complete a privacy review before onboarding real students.
