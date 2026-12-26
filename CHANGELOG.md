# Changelog

All notable changes to SaaS Agents Kit are documented here.
Format follows Keep a Changelog; versions follow Semantic Versioning.

## [2.21.0] — 2026-12-26

### Changed
- **Antigravity commands are skills now, not workflows.** Legacy
  Markdown workflows (`.agents/workflows/`) were deprecated upstream
  and stopped working on 2026-10-19, so `scripts/sync-antigravity.py`
  now generates each of the 14 kit commands as a skill at
  `.agents/skills/kit-<command>/SKILL.md` (valid `name`/`description`
  frontmatter, steps, human gates, and output contract preserved
  verbatim from `.claude/commands/`). The `kit-` prefix avoids name
  collisions with regular skills (`security-audit` exists as both).
  Invoke by mentioning `kit-onboard` / `/onboard` or describing the
  task. Stale generated files are pruned on sync and reported as
  drift under `--check`; `GEMINI.md` counts are now computed, not
  hardcoded. Total Antigravity skills: 70 (56 skills + 14 commands).
- **`docs/ANTIGRAVITY-AR.md` rewritten** with correct counts, install
  steps, command-skill invocation, optional global install
  (`~/.gemini/config/skills/`), rule limits (24,000-byte cap;
  `AGENTS.md` is 17,011 bytes), and the honest note that the package
  is machine-verified but not yet run inside Antigravity on Omar's
  machine. Local build only — not published.

## [2.20.0] — 2026-12-24

### Added
- **Governed-runs mechanisms completed** (gap analysis of the full
  Confluxor manual study against v2.19; original Arabic text, patterns
  only): concurrent budget limits (tenant / run / period, one
  reservation charged against all), paid or recipient-changing fallback
  requires explicit documented authority as a new linked run, replay
  semantics for operation identities (identity saved before dispatch;
  identical replay returns the original receipt, different inputs under
  the same identity are a rejected conflict), and a clarification
  section — a missing decision stops the dependent work as a saved
  question answered once by its owner, never a silent guess. Approval
  gates now cross-reference the content-hash confirmation tokens in
  `agent-guardrails.md` section 2.
- **Acceptance register template** (`docs/templates/acceptance-register.md`):
  one row per capability claim with evidence, evidence scope, explicit
  Proven / Conditional / Blocked state, owner, evidence date, and what
  makes the evidence stale; wired into `/release`, which reads the
  register from the file and stops on in-scope Blocked rows. `/incident`
  now names the query-before-retry rule for uncertain external effects,
  and the README playbook list names governed runs.

## [2.19.0] — 2026-12-24

### Added
- **Governed runs playbook** (`docs/playbooks/governed-runs.md`, original
  Arabic text; patterns adapted from the Confluxor V1 Engineering Manual
  Omar supplied — a pre-release governed agent-engineering platform,
  referenced as patterns only, not adopted as a tool): the model
  proposes and the host decides, authority resolved before work or
  disclosure, immutable source baseline with linked intent-to-receipt
  identifiers, cost reserved before dispatch and settled after (unknown
  charges stay open, never zeroed), uncertain external effects queried
  before any retry with idempotency keys, and an acceptance register
  where every capability claim carries scoped evidence and an explicit
  proven/conditional/blocked state. Wired into the constitution.

## [2.18.0] — 2026-12-23

### Added
- **`readme-writer` skill** (original, Omar's own prompt kept verbatim):
  write a clear, professional, comprehensive project README for a mixed
  audience — developers, hiring managers, non-technical stakeholders —
  covering fundamentals (title, table of contents, description, problem),
  technical details (stack and rationale, process, getting started), and
  the storytelling layer (motivation, challenges and solutions, outcomes,
  limitations and future work, intended use, credits and license).
  Kit now ships **56 skills**.

## [2.17.0] — 2026-12-23

### Added
- **UI UX Pro Max skill vendored** (`ui-ux-pro-max`, MIT,
  [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)
  pinned `8b5fb8cac306`): searchable design-intelligence catalog — 80 UI
  styles, 194 product palettes and reasoning profiles, 74 font pairings,
  141 UX guidelines, 25 chart types, 23 stack guides — with Python
  standard-library search scripts (no network calls; secret scan clean;
  `scripts/tests/` removed to reduce size). Kit now ships **55 skills**.
- Constitution guard: a generated design system is a starting proposal,
  never the identity — brand tokens in `PROJECT.md`, Arabic RTL, and the
  project font (Cairo unless a brand guide says otherwise) override its
  palette/typography picks, and its output passes `design-anti-ai.md`
  before any screen is built from it.

## [2.16.0] — 2026-12-22

### Added
- **Boilerplate options playbook** (`docs/playbooks/boilerplate-options.md`):
  a decision matrix for the kit's open boilerplate question — MakerKit Lite
  and Vercel `with-supabase` for Arabic Supabase SaaS, Payload for content
  products, and [A7s Builder](https://github.com/A7s-AI/a7s-builder)
  (MIT, Cloudflare Workers/D1/R2 AI-product starter) as reference for
  global AI products — judged by Arabic RTL first, provable tenant
  isolation, local payments, exit ownership, and stripping sponsor-default
  provider steering. A7s conflicts recorded: no Arabic in its 8 languages,
  no Supabase/Postgres/RLS, Egypt payments unaddressed, unverified
  marketing claims. Wired into the constitution: a template's agent
  instructions never override the kit. Nothing installed or scaffolded.

## [2.15.1] — 2026-12-21

### Fixed
- Vendored `app-setup` from meta/agentic-tools (same pinned commit
  `d69127104456`, MIT): `whatsapp-business-integration` runs it to create
  the Meta app, but v2.15.0 shipped without it, so that step had no skill
  to run. Kit now ships 54 skills.

## [2.15.0] — 2026-12-21

### Added
- **8 official Meta skills** vendored from
  [meta/agentic-tools](https://github.com/meta/agentic-tools) (MIT, pinned
  commit `d69127104456`, secret scan clean): `whatsapp-business-integration`,
  `webhook-setup`, `debug-webhooks`, `app-review-prep`, `compliance-check`,
  `debug-access-token` (token never enters agent context), `api-health`,
  and `signal-doctor` for ads conversion tracking. They run through Meta's
  official MCP servers (devtools, WhatsApp Business Tools, Ads) after an
  OAuth connect; without that connection they are guidance only. Kit now
  ships 53 skills. License and notice recorded in `THIRD_PARTY_NOTICES.md`;
  group mapped in `docs/SKILLS.md`.

## [2.14.0] — 2026-12-21

### Added
- **Design system options playbook** (`docs/playbooks/design-system-options.md`):
  Meta [Astryx](https://github.com/meta/astryx) (MIT, Beta) as an
  **optional** design system for dense dashboard/CRM screens on React 19 —
  when to choose it vs shadcn/custom, a mandatory Arabic-RTL + brand-font
  trial-screen gate with measured bundle/build impact before adoption,
  exact version pinning while Beta, hand-merging its CLI guide so it never
  replaces the kit constitution, theme-first customization with swizzle as
  a documented last resort, and no mixing two systems in one screen.
  Wired into the constitution: a component library never overrides the
  RTL/identity/anti-AI design rules. No Astryx code vendored or installed.

## [2.13.0] — 2026-12-20

### Added
- **Verification invariants playbook** (`docs/playbooks/verification-invariants.md`),
  patterns adapted from
  [100x Engineer Skill](https://github.com/DeadInternetStudios/100x-engineer-skill)
  (MIT; no code copied, tool not installed): written invariants for
  money/stock/tenancy/roles logic, generated-input checks against an
  independent model, planted-defect proof for every check, a check
  ledger whose entries go stale when covered code changes, evidence-based
  completion reports, and independent review. Wired into the constitution
  as a non-negotiable for money/tenancy logic.

## [2.12.0] — 2026-12-19

### Added
- **Harness meta-skills** vendored from
  [revfactory/harness](https://github.com/revfactory/harness) at pinned
  commit `3d02ed34bc0b` (Apache-2.0, notice row added): `harness`
  (design domain agent teams — 6 architecture patterns, 3 execution
  modes, per-agent model-tier policy, traceable verification with A/B
  skill testing) and `harness-evolve` (retrospective evolution loop;
  upstream `evolve` renamed per upstream install guidance). The kit now
  ships 45 skills across Claude Code, Copilot, and Antigravity formats.

## [2.11.0] — 2026-12-19

### Added
- **9 Matt Pocock skills** vendored from
  [mattpocock/skills](https://github.com/mattpocock/skills) at pinned
  commit `6634aff3416b` (MIT, notice row added): `grill-with-docs`,
  `grill-me`, `domain-modeling`, `codebase-design`,
  `improve-codebase-architecture`, `prototype`, `triage`, `handoff`,
  `writing-for-agents`. Duplicates of existing skills (tdd,
  diagnosing-bugs, code-review, retro) deliberately skipped. The kit now
  ships 43 skills across Claude Code, Copilot, and Antigravity formats.

## [2.10.0] — 2026-12-19

### Added
- **Google Antigravity format**: `scripts/sync-antigravity.py` generates
  `.agents/` (14 custom agents, 34 skills, 14 slash workflows from the
  commands, model-decision rules pointing at each playbook) plus
  `GEMINI.md`, all from the `.claude/` source with `--check` drift
  detection — same one-source pattern as the Copilot sync. `AGENTS.md`
  (the constitution) is read by Antigravity as-is. Arabic guide at
  `docs/ANTIGRAVITY-AR.md`; `docs/RUNTIMES.md` and install steps updated.
  Generated skills are gitignored like Copilot's. Not yet run inside
  Antigravity itself; first real run is the verification.

## [2.9.0] — 2026-12-19

### Added
- **8 official Anthropic skills** vendored from
  [anthropics/skills](https://github.com/anthropics/skills) at pinned
  commit `c82f95bc9d46` (Apache-2.0, each keeps its `LICENSE.txt`;
  notice row added): `frontend-design`, `webapp-testing` (Playwright),
  `mcp-builder`, `skill-creator`, and the document skills `docx`, `pdf`,
  `pptx`, `xlsx`. The kit now ships 34 skills; `docs/SKILLS.md` maps the
  new groups to their agents. No overlap with the existing 26.

## [2.8.0] — 2026-12-19

### Added
- **`docs/playbooks/codebase-context.md`** — optional local codebase
  index for the agent, with Repowise (github.com/repowise-dev/repowise,
  AGPL-3.0) as the recommended tool after a measured trial on a real CRM
  copy (121 files indexed in 24s, zero LLM cost, verified context
  answers; CLI `ask` weak without an LLM provider, value is in MCP
  tools). Rules: index is evidence not truth, verify against files,
  keep secrets out, review files it writes before committing, never copy
  its AGPL code into kit or product, optional tool never a gate. Wired
  into the constitution and README.

## [2.7.0] — 2026-12-19

### Added
- **`docs/playbooks/security-review.md`** — security review as focused
  parallel tasks with hypotheses (roles, official-path bypass, tenant
  isolation, secrets, injection, webhooks, uploads) instead of a generic
  "find vulnerabilities" prompt; unified finding schema; validate before
  reporting (High/Critical need proof on a copy or sandbox, never
  production; unverified items are labelled suspicion); de-duplication
  and ranking by exploitability; share-safe evidence bundles; review
  cadence tied to auth/roles/payments/customer-data changes. Wired into
  the constitution, README, and the security agent. Patterns inspired by
  open-kritt (github.com/Kritt-ai/open-kritt, AGPL-3.0); no code copied.
  Hard rule: only code we own or are authorized in writing to test.

## [2.6.0] — 2026-12-19

### Added
- **Self-healing section** in `docs/playbooks/loop-engineering.md`
  (section 7): surgical smallest-scope edits preserving formatting,
  structured failure data (test, file, line, exception, expected/actual)
  feeding the next attempt, a default max-3-attempts cap with human
  escalation, isolated sandbox verification (no network, read-only
  filesystem, resource limits, hard timeout kill), and a ban on editing
  tests or loosening acceptance criteria to pass. Cross-referenced from
  `agent-guardrails.md` and the constitution. Patterns inspired by
  AST-Healing-Coder (github.com/Hi1talib1World/langgraph-mcp-coding-assistant-project);
  no code copied (that repo has no LICENSE file).

## [2.5.0] — 2026-12-19

### Added
- **`docs/playbooks/loop-engineering.md`** — original playbook for running
  agents in continuous loops above the per-feature pipeline: four separated
  functions (discover / execute / verify / state), L1 report-only → L2
  assisted → L3 unattended graduation on a week of verified numbers,
  pattern table (daily triage, PR babysitter, CI/dependency sweepers,
  changelog drafter) with cadence and cost notes, written cost caps with
  auto-stop, known failure modes with pre-designed responses, and a
  pre-launch checklist. Human gates never graduate. Patterns inspired by
  Loop Engineering (MIT, github.com/cobusgreyling/loop-engineering);
  no code copied, CLI not bundled.
- **`docs/templates/loop-state.md`** — `STATE.md` template: last run,
  rolling track record, and written level decisions.
- Constitution working agreement: loops graduate on evidence, gates never do.

## [2.4.0] — 2026-12-19

### Added
- **`scripts/sync-copilot.py`** — one source of truth across tools:
  `.claude/` stays canonical and the VS Code Copilot format is generated
  into `.github/` (14 `agents/*.agent.md`, 14 `prompts/*.prompt.md` with
  `${input:...}` placeholders, 26 `skills/` in shared Agent Skills
  format, and `muse-instructions.md`). `--check` reports drift for CI,
  `--link` symlinks skills instead of copying, stale generated files are
  pruned, and unmarked files in `.github/` are never touched. Pattern
  inspired by Chops (github.com/Shpigford/chops): organize skills across
  tools without diverging copies.
- Constitution working agreement: edit `.claude/`, re-run sync, never
  hand-edit generated files. `install.sh` now copies `scripts/` and
  prints the Copilot sync step. Generated `.github/skills/` is
  gitignored (regenerable); generated agents/prompts are committed.

## [2.3.0] — 2026-12-19

### Added
- **`docs/playbooks/agent-guardrails.md`** — original playbook applying
  fail-closed scope enclaves, single-use HMAC confirmation tokens bound
  to the exact payload, prompt-injection taint isolation, least-privilege
  encrypted token storage, preview-and-hold with a kill switch, and
  evidence-only audit reporting to SaaS/automation agents (sales bots,
  Meta inboxes, multi-brand CRM). Patterns inspired by the ARES project
  (MIT, github.com/Mafifrizi/ARES); no code copied. Includes a pre-launch
  checklist and red-flags table.
- Constitution working agreement: agent guardrails are enforced in code,
  not prompts, pointing at the new playbook.

## [2.2.0] — 2026-12-19

### Added
- **26 vendored skills** in `.claude/skills/`, merged from Omar's expanded
  kit variant: superpowers process skills (brainstorming, writing-plans,
  TDD, systematic-debugging, verification-before-completion, subagent
  workflows, code-review discipline), Cloudflare `security-audit`
  (diff/unit review, attack classes, data isolation, supply chain),
  anti-slop UI/copy/code skills, `ux-a11y-rtl` (WCAG 2.2 + Arabic-first
  RTL checklist), Paperclip `para-memory-files`, and an original
  `task-decomposition`. All sources MIT, pinned commits and license
  texts in `THIRD_PARTY_NOTICES.md` + `THIRD_PARTY/licenses/`.
- `docs/SKILLS.md` (skills map, optional add-ons, security-audit cost
  and container warnings) and `docs/RUNTIMES.md` (Paperclip/OpenWorker
  as untested optional agent-team hosts).
- Constitution rule: skills are subordinate to human instructions and
  the human gates; skill-read external content is data, not orders.
- `install.sh` now also copies `THIRD_PARTY/` and
  `THIRD_PARTY_NOTICES.md` so licenses travel with the skills.

### Notes
- The 14 deep agents, 14 commands, and playbooks from v2.1 are
  unchanged; the variant's thin agents/commands were not merged.
- Optional heavy add-ons (Impeccable, full XIAS gates) are documented,
  not bundled or auto-installed.

## [2.1.0] — 2026-12-19

Lessons from the Brand CRM trial (2026-12-19), the kit's first run
against a real project. Four read-only checks (reviewer, security+db,
ux/design, converge+qa+product) exposed process gaps in the kit
itself; this release closes the ones Omar approved.

### Changed
- **`/onboard` is now mandatory.** It runs immediately after install,
  before any other command; `install.sh` next-steps say so as step 1,
  and the constitution's Working Agreements require every command and
  agent to check `PROJECT.md` is filled first — `<fill: ...>`
  placeholders mean STOP and onboard (except `/onboard` itself). In the
  trial, agents ran against a blank `PROJECT.md`, which starves them
  of project facts and invalidates reviews.
- **`/converge` no-spec fallback.** With no spec, the README may serve
  as the contract, but every item is graded `PARTIAL` at best
  (implemented is not verified), the verdict is `NOT CONVERGED` by
  default, and the first action item is writing the spec. `MET` is
  never graded on code existence alone without run/test evidence.
- **Money rule amended** (constitution, `billing`, `developer`):
  integer minor units remain preferred end to end, but fixed-point
  `numeric` in the database (e.g. `numeric(12,2)`, as Brand CRM uses)
  is acceptable only if documented in `PROJECT.md` and there is zero
  float arithmetic in client or server code — compute in minor units,
  format only at display. Float math on money is always a finding.
- **`qa` test floor is a headline finding.** Zero automated tests, no
  lint, or no CI now headlines the QA report instead of footnoting it,
  with a minimum floor before the first customer: automated
  tenant-isolation deny-tests, `test` + `lint` scripts in
  `PROJECT.md`, and minimal CI. Manual placeholder tests (UUID
  substitution, never recorded as run) are unproven and graded as no
  evidence.

## [2.0.0] — SaaS Engineering OS

### Added
- **Validation gate** (`/validate`): who pays, evidence, kill criteria —
  required before any large build.
- **New commands:** `/lite` (small low-risk changes), `/bugfix`
  (reproduce-first fixes), `/design-review` (RTL, accessibility,
  anti-AI-look), `/converge` (implementation vs. spec reconciliation).
- **Playbooks:** step-by-step operating procedures for recurring SaaS
  work (feature, incident, release, billing change, tenant onboarding).
- **Enforcement templates:** pull request template with evidence and
  human-gate checklist; CI workflow template (least-privilege, no deploy
  job) to adapt to `PROJECT.md` commands.
- **Expanded `PROJECT.md` template:** validation evidence, tenancy/access,
  plans/entitlements, Egypt payment considerations, design tokens,
  environments, compliance, north star metric, never-change list.
- **Worked example:** `examples/PROJECT.example.md` for an online-brand
  CRM (clearly marked EXAMPLE, no real data or prices).
- **Safe installer:** `install.sh` refuses to overwrite any existing file
  and aborts listing conflicts before copying anything.
- **Anti-rationalization rules** and **verification-before-completion**
  requirements in the constitution: fresh command output or no claim.

### Changed
- **Deeper agents:** all 14 agents (product, architect, developer,
  reviewer, qa, security, devops, sre, db-engineer, billing, ux, docs,
  data-analyst, tech-debt) rewritten with explicit scope, inputs,
  outputs, and limits.
- **Read-only reviewer and security:** review and audit agents report
  findings only; fixes return to the implementing agent and are
  re-reviewed. Author is never final reviewer.
- **Constitution (`AGENTS.md`)** now codifies SaaS non-negotiables:
  tenancy with RLS + GRANTs together, entitlements single source of
  truth, money in integer minor units, webhook idempotency + HMAC +
  replay protection, privacy export/delete, observability with request
  and tenant IDs, RTL logical properties.
- **Human gates** made explicit and exhaustive: architecture, production
  migration, deploy, billing, customer data, deletion, spending,
  external communication, merge. No auto-merge, no auto-deploy.
- **Defaults:** Arabic replies, English code/commits; modular monolith;
  ADR before architecture; Arabic RTL first-class; designs must not look
  AI-generated.
- **Egypt payments** (Paymob/Fawry/wallets/kiosk) framed as design
  considerations per project; tax/e-invoicing marked
  unverified-to-confirm instead of assumed.

### Notes
- v2 is a process/rules layer (SaaS Engineering OS), not boilerplate.
  A boilerplate layer is a possible future addition; the choice between
  MakerKit Lite and the official `with-supabase` template remains an
  open decision for Omar.
- License to be chosen by Omar.
