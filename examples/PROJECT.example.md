# PROJECT.example.md — EXAMPLE ONLY

> ⚠️ **EXAMPLE — illustrative, not a real project.**
> Every name, plan, and detail below is invented for teaching purposes.
> No secrets, no real customer data. Plan names are examples; **no amounts
> are stated as facts** — any amount a real project uses is set by its
> human owner. Copy the structure, replace every value.

Last updated: EXAMPLE · Owner: EXAMPLE

---

## 1. Product

- **Name:** BrandDesk CRM (example name)
- **One-line description:** A simple CRM for small online brands to manage
  orders, customers, invoices, and follow-ups in one Arabic-first place.
- **Target customer:** Small Egyptian online brands selling via social
  media and messaging apps, 1–10 people, Arabic-speaking.
- **Problem it solves:** Orders scattered across chats and spreadsheets;
  no reliable view of who ordered, who paid, who needs a follow-up.
- **Current stage:** Pilot (example).
- **Out of scope (explicitly):** Retail point-of-sale, warehouse
  management, advertising management.

## 2. Validation Evidence

- **Who pays?** The brand owner (example assumption to verify).
- **Evidence so far:** EXAMPLE — e.g. "3 pilot brands using it weekly
  for manual order entry" would go here with real dates in a real file.
- **Strongest evidence:** `<example: paying pilot / signed commitment>`
- **Weakest assumption:** Brands will keep entering orders manually
  instead of reverting to spreadsheets.
- **Kill criteria:** EXAMPLE — "If pilot brands stop weekly use within
  the agreed trial window, pause and re-validate before building billing."
- **Next validation step + date:** `<example: one step, one date>`

## 3. Stack

- **Frontend:** Next.js (App Router), TypeScript
- **Backend / API:** Same Next.js app — modular monolith
- **Database:** Supabase (Postgres)
- **Auth:** Supabase Auth
- **Hosting:** Vercel
- **Background jobs / queues:** None yet (example)
- **Email / messaging:** None yet; follow-ups are manual in the pilot
- **Analytics / error tracking:** To be chosen; structured logs with
  request ID + tenant ID from day one
- **Key constraints:** Small team, Arabic RTL UI, low running cost

## 4. Exact Commands

```sh
# Install dependencies
bun install

# Run locally (dev)
bun run dev

# Tests
bun run test

# Lint
bun run lint

# Typecheck
bun run typecheck

# Build
bun run build

# Database migrations (local)
supabase migration new <name>   # create; apply per project runbook

# Seed / fixtures (synthetic data only)
bun run seed
```

- **Package manager + version:** bun (example — pin the real version)
- **Runtime version:** Node LTS (example — pin the real version)
- **Required env vars (names only):** `NEXT_PUBLIC_SUPABASE_URL`,
  `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`
  (server-only; values live in the platform secret store)

## 5. Tenancy and Access

- **Tenancy model:** Multi-tenant, shared database, `brand_id` on every
  tenant-owned table (orders, customers, invoices, follow-ups), RLS on.
- **Tenant identifier:** `brand_id`, derived server-side from the
  authenticated user's membership — never trusted from the client.
- **Roles (example):** Owner (full), Staff (orders/customers/follow-up,
  no billing or deletion), Viewer (read-only reports).
- **Authorization enforcement:** RLS policies + server-side checks on
  every API route. UI hiding is not authorization.
- **RLS + GRANTs policy:** Every new table ships RLS policies and
  explicit `GRANT`s in the same migration.
- **Admin / support access:** None by default; any support access is
  human-approved, time-boxed, and logged.
- **Tenant isolation tests:** Automated tests proving Brand A cannot
  read/write/export Brand B's orders, customers, or invoices.

## 6. Plans and Entitlements

> EXAMPLE plan names only. **No amounts are stated** — pricing is a human
> decision in a real project.

| Plan | Who it's for | Limits / entitlements (example) | Price |
|---|---|---|---|
| Starter (example) | Single-owner brand | 1 seat, core orders/customers | Set by human |
| Growth (example) | Small team | More seats, invoices, reports | Set by human |

- **Entitlement source of truth:** Subscription record per brand; feature
  checks read from it, never hard-coded per screen.
- **Trial policy:** To be decided by human (example placeholder).
- **Upgrade / downgrade behavior:** To be decided; auditable events.
- **Cancellation / refund policy:** Human-approved wording required.

## 7. Payments

- **Provider(s):** Cash on delivery (COD) tracking in the pilot;
  **Paymob under consideration** for online payment links/cards.
- **Egypt payment considerations:** COD is the default expectation for
  many small brands; evaluate Paymob, Fawry, mobile wallets, and
  kiosk/cash networks against how pilot customers actually pay before
  integrating any of them.
- **Billing cycle:** To be decided (example).
- **Webhook handling (when a provider is integrated):** HMAC signature
  verification, idempotency on provider event ID, replay window,
  raw event persisted before applying effects.
- **Failed payment / dunning:** To be designed with billing; no silent
  access cut-off without a grace policy.
- **Tax / e-invoicing:** **UNVERIFIED-TO-CONFIRM** — check official
  requirements / accountant before issuing real invoices as tax documents.
- **Go-live gate:** Real charges require explicit human approval.

## 8. Design System and Brand Tokens

- **Brand feel (example):** Calm, practical, trustworthy; never flashy,
  never generic-template looking.
- **Colors:** `<example: define primary/accent/background/text hex tokens>`
- **Typography:** Arabic font first (example: Cairo or IBM Plex Sans
  Arabic), Latin fallback; clear size scale.
- **Spacing / radius / shadows:** Token scale in code; no one-off values.
- **Direction:** Arabic RTL first-class, logical properties only;
  English LTR supported from the same stylesheet.
- **Components:** Custom components on design tokens (example).
- **Anti-AI-look rules:** No generic gradients, no glassmorphism filler,
  no decorative blobs; hierarchy through type, spacing, and real data.
- **Accessibility target:** WCAG 2.2 AA; visible focus, full keyboard path.

## 9. Environments

| Environment | Purpose | URL | Data |
|---|---|---|---|
| Local | Development | localhost (example port) | Synthetic only |
| Staging / Preview | Review before production | Preview deployments | Synthetic |
| Production | Pilot brands | `<example URL>` | Real — human gates apply |

- **Deploy process:** Manual approval; no auto-deploy to production.
- **Rollback:** Redeploy previous build; schema changes are new-only
  migrations with a rollback note.
- **Backups:** Supabase backups per plan; restore test date recorded here.
- **Secrets location:** Vercel / Supabase secret stores — names only here.

## 10. Compliance and Privacy

- **Personal data collected (example):** Brand staff accounts; customer
  names/phones/addresses entered by the brand for order fulfillment.
- **Data residency / processors:** Supabase + Vercel (example; record
  regions in a real file).
- **Export path:** Brand owner can export orders/customers/invoices (CSV).
- **Deletion path:** Owner requests deletion; execution is a human gate.
- **Retention:** To be defined (example).
- **Legal/tax status:** Tax/e-invoicing **UNVERIFIED-TO-CONFIRM**.

## 11. Metrics and North Star

- **North star metric (example):** Weekly active brands that record and
  follow up orders in the CRM.
- **Supporting metrics:** Orders recorded per brand/week, follow-up
  completion, pilot-to-paid conversion, error rate.
- **Where measured:** Product database queries / dashboard (example).
- **Review cadence:** Weekly `/kpi`.
- **Targets:** Set by human with dates; none invented here.

## 12. Constraints and Never-Change List

- **Never change without human approval:** Tenancy model, plan structure,
  public pricing claims, brand identity.
- **Hard constraints (example):** Manual order entry must stay fast;
  Arabic RTL is non-negotiable.
- **Known risks (example):** Manual entry fatigue; COD reconciliation
  errors; scope creep into POS/inventory.

## 13. Definition of Done (project additions)

- Arabic copy reviewed for natural Egyptian-friendly phrasing.
- Tenant isolation test added for every new tenant-owned table.
- Invoice output checked in RTL print/PDF layout.
- Constitution Definition of Done in `AGENTS.md` fully applies.
