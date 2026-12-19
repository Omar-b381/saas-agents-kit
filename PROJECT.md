# PROJECT.md — Project Context Template

> Fill every section with this project's real facts. Placeholders look like
> `<fill: ...>` — a placeholder left in place means "unknown", and agents
> must treat it as unknown, never guess. No secrets in this file, ever:
> secret *names* and where they live, never values.

Last updated: `<fill: YYYY-MM-DD>` · Owner: `<fill: name>`

---

## 1. Product

- **Name:** `<fill: product name>`
- **One-line description:** `<fill: what it does, for whom>`
- **Target customer:** `<fill: segment, size, geography, language>`
- **Problem it solves:** `<fill: the painful, recurring job>`
- **Current stage:** `<fill: idea / validation / MVP / pilot / paying customers / scale>`
- **Out of scope (explicitly):** `<fill: what this product will not do>`

## 2. Validation Evidence

> No large build without this section answered. See `/validate`.

- **Who pays?** `<fill: the person/role who pays, not just who uses>`
- **Evidence so far:** `<fill: interviews, waitlist, pilot commitments, payments — with dates and counts; "none yet" is a valid honest answer>`
- **Strongest evidence:** `<fill: the single most convincing signal>`
- **Weakest assumption:** `<fill: what must be true that is not yet proven>`
- **Kill criteria:** `<fill: measurable conditions under which we stop or pivot, e.g. "fewer than N paying pilots by DATE">`
- **Next validation step + date:** `<fill: one step, one date>`

## 3. Stack

- **Frontend:** `<fill: framework + version>`
- **Backend / API:** `<fill: framework + version, or "same app (modular monolith)">`
- **Database:** `<fill: engine + provider>`
- **Auth:** `<fill: provider / approach>`
- **Hosting:** `<fill: provider(s), regions>`
- **Background jobs / queues:** `<fill: tool, or "none yet">`
- **Email / messaging:** `<fill: provider, or "none yet">`
- **Analytics / error tracking:** `<fill: tools, or "none yet">`
- **Key constraints:** `<fill: e.g. must run on X, budget ceiling, team skills>`

## 4. Exact Commands

> Agents run exactly these. If a command changes, update this section in
> the same PR.

```sh
# Install dependencies
<fill: exact install command>

# Run locally (dev)
<fill: exact dev command>

# Tests (unit / integration / e2e — list each)
<fill: exact test command(s)>

# Lint
<fill: exact lint command>

# Typecheck
<fill: exact typecheck command>

# Build
<fill: exact build command>

# Database migrations (local)
<fill: exact local migration command>

# Seed / fixtures (synthetic data only)
<fill: exact seed command, or "none">
```

- **Package manager + version:** `<fill: e.g. bun / npm / pnpm + version>`
- **Runtime version:** `<fill: e.g. Node LTS version>`
- **Required env vars (names only):** `<fill: NAME_1, NAME_2 — values live in the secret store>`

## 5. Tenancy and Access

- **Tenancy model:** `<fill: single-tenant / multi-tenant shared DB with tenant_id + RLS / schema-per-tenant / DB-per-tenant>`
- **Tenant identifier:** `<fill: column/claim name and where it comes from>`
- **Roles:** `<fill: role list and what each can do>`
- **Authorization enforcement:** `<fill: where checks happen — RLS, API layer, both>`
- **RLS + GRANTs policy:** `<fill: confirm both ship together per new table; note any exceptions>`
- **Admin / support access:** `<fill: who, how audited, how time-boxed>`
- **Tenant isolation tests:** `<fill: where they live, how to run them>`

## 6. Plans and Entitlements

> Entitlements derive from one source of truth. Prices are set by the
> human — agents never invent amounts.

| Plan | Who it's for | Limits / entitlements | Price |
|---|---|---|---|
| `<fill: plan name>` | `<fill: segment>` | `<fill: seats, records, features>` | `<fill: amount + currency + period, set by human>` |
| `<fill: plan name>` | `<fill: segment>` | `<fill: seats, records, features>` | `<fill: amount + currency + period, set by human>` |

- **Entitlement source of truth:** `<fill: table/service that decides access>`
- **Trial policy:** `<fill: length, card required?, what happens at end>`
- **Upgrade / downgrade behavior:** `<fill: immediate vs end-of-period, proration>`
- **Cancellation / refund policy:** `<fill: human-approved wording>`

## 7. Payments

- **Provider(s):** `<fill: e.g. Paymob / Fawry / wallet / kiosk / COD / card — chosen per customer reality>`
- **Egypt payment considerations:** `<fill: which of Paymob, Fawry, mobile wallets, kiosk/cash networks, COD apply here, and why>`
- **Billing cycle:** `<fill: monthly / annual / per-transaction>`
- **Webhook handling:** `<fill: signature verification, idempotency key, replay window, raw-event storage>`
- **Failed payment / dunning:** `<fill: retries, grace period, access behavior>`
- **Tax / e-invoicing:** `<fill: status — default: UNVERIFIED-TO-CONFIRM until checked with official source/accountant>`
- **Go-live gate:** real charges require explicit human approval.

## 8. Design System and Brand Tokens

- **Brand feel:** `<fill: three adjectives; what it must never look like>`
- **Colors:** `<fill: primary, accent, background, text, semantic colors — hex values>`
- **Typography:** `<fill: Arabic font, Latin font, scale>`
- **Spacing / radius / shadows:** `<fill: scale tokens>`
- **Direction:** Arabic RTL first-class; logical properties only.
  `<fill: confirm RTL + LTR scope>`
- **Components:** `<fill: component library or custom; where tokens live in code>`
- **Anti-AI-look rules:** `<fill: project-specific bans, e.g. no generic gradients, no stock illustration style X>`
- **Accessibility target:** `<fill: e.g. WCAG 2.2 AA; keyboard + focus rules>`

## 9. Environments

| Environment | Purpose | URL | Data |
|---|---|---|---|
| Local | Development | `<fill: localhost port>` | Synthetic only |
| Staging / Preview | `<fill: purpose>` | `<fill: URL or "none yet">` | `<fill: synthetic / anonymized>` |
| Production | Real customers | `<fill: URL>` | Real — human gates apply |

- **Deploy process:** `<fill: steps; manual approval point; no auto-deploy>`
- **Rollback:** `<fill: how to revert app and schema>`
- **Backups:** `<fill: frequency, retention, last restore test date>`
- **Secrets location:** `<fill: platform secret store name — never values here>`

## 10. Compliance and Privacy

- **Personal data collected:** `<fill: categories and purpose for each>`
- **Data residency / processors:** `<fill: providers that touch customer data>`
- **Export path:** `<fill: how a customer exports their data>`
- **Deletion path:** `<fill: how deletion is requested and executed; human gate>`
- **Retention:** `<fill: how long logs/backups/deleted data are kept>`
- **Legal/tax status:** `<fill: UNVERIFIED-TO-CONFIRM items listed explicitly>`

## 11. Metrics and North Star

- **North star metric:** `<fill: one metric that means customers get value>`
- **Supporting metrics:** `<fill: activation, retention, revenue, reliability>`
- **Where measured:** `<fill: tool/dashboard/queries>`
- **Review cadence:** `<fill: e.g. weekly /kpi>`
- **Targets:** `<fill: human-set targets with dates, or "not set yet">`

## 12. Constraints and Never-Change List

- **Never change without human approval:** `<fill: e.g. public URLs, pricing page claims, brand identity, tenancy model>`
- **Hard constraints:** `<fill: budget, timeline, platform, contractual>`
- **Known risks:** `<fill: top risks and mitigations>`

## 13. Definition of Done (project additions)

> The constitution's Definition of Done in `AGENTS.md` always applies.
> Add project-specific items here.

- `<fill: e.g. Arabic copy reviewed by native speaker>`
- `<fill: e.g. tenant isolation test added for every new table>`
- `<fill: ...>`
