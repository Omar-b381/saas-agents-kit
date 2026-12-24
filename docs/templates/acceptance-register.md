# Acceptance Register: <product / release>

<!-- Copy to docs/acceptance-register.md in the project. One row per
     capability claim — a claim without a row is not evidence, and a row
     without fresh evidence is not proven. Playbook:
     docs/playbooks/governed-runs.md (section 5).
     Rules:
     - State is exactly one of: Proven | Conditional | Blocked.
     - Evidence scope names what was actually checked (source, target,
       policy, process). An isolated/synthetic success never proves a
       live run; a green test suite never proves release acceptance.
     - Blocked is written as Blocked, with the blocker named — never
       hidden, never rounded up to Conditional.
     - Evidence goes stale when the code, target, or policy it checked
       changes. Stale evidence downgrades the row until re-run.
     - No secrets, customer data, or invented metrics in this file. -->

- **Scope:** <release / product area this register covers>
- **Owner:** <human who accepts or rejects each row>
- **Updated:** <YYYY-MM-DD>

## Register

| # | Claim | Evidence | Evidence scope | State | Owner | Evidence date | Stale when |
|---|---|---|---|---|---|---|---|
| A1 | <capability, stated so it can fail> | <command output / receipt / link> | <synthetic \| pilot \| live; exact target> | Proven / Conditional / Blocked | <name> | <YYYY-MM-DD> | <change that invalidates it> |

## Release reading

<!-- Filled at /release time, from the rows above — never from memory. -->

- **Proven:** <count> · **Conditional:** <count, each condition named> ·
  **Blocked:** <count, each blocker named>
- **In-scope Blocked rows stop the release** unless the human explicitly
  removes the claim from scope in writing here.
- **Conditional rows ship only with their condition stated** wherever the
  capability is claimed (release notes, client message, store listing).

## Decision log

<!-- State changes are dated decisions with evidence, not silent edits. -->

- <YYYY-MM-DD> — Register created. Review due <date>.
