<!-- SaaS Agents Kit v2 — pull request template.
     Evidence, not claims: paste real, fresh command output below.
     The author is never the final reviewer. No auto-merge, no auto-deploy. -->

## What

<!-- What does this change do, in plain language? One concern per PR. -->

## Why

<!-- The problem or opportunity. Link the issue/ticket if one exists. -->

## Spec

<!-- Link to the spec / acceptance criteria this implements.
     If behavior deviates from the spec, list every deviation here. -->

- Spec link:
- Deviations from spec (or "none"):

## Evidence — real test output

<!-- Paste FRESH output from the current state of this branch.
     "Passed earlier" is not evidence. Include command + result. -->

```text
$ <exact test command from PROJECT.md>
<paste output>
```

```text
$ <exact lint command from PROJECT.md>
<paste output>
```

```text
$ <exact typecheck command from PROJECT.md>
<paste output>
```

## Checklist

- [ ] Tests written/updated and passing (fresh output pasted above)
- [ ] Lint and typecheck clean (fresh output pasted above), or remaining
      warnings listed and explicitly accepted
- [ ] Tenant isolation: cross-tenant access tested for any data-access
      change (read/write/export), including IDs in URLs
- [ ] Migrations are new files only; no edited historical migrations;
      new tables ship RLS policies **and** GRANTs together
- [ ] No secrets, credentials, or real customer data in code, fixtures,
      logs, or this PR description
- [ ] Money handled in integer minor units; entitlements read from the
      single source of truth (if billing-adjacent)
- [ ] Webhooks (if touched): HMAC verification, idempotency on provider
      event ID, replay protection — all tested
- [ ] RTL + accessibility checked if UI changed (logical properties,
      keyboard path, focus, labels, contrast, bidi text)
- [ ] Design matches `PROJECT.md` brand tokens; does not look AI-generated
- [ ] Docs and changelog updated where behavior or operations changed
- [ ] Independent review completed by someone other than the author
      (reviewer/security agents are read-only)
- [ ] Human gates: architecture / production migration / deploy /
      billing / customer data / deletion / spending — approval obtained
      where applicable, or explicitly not applicable
- [ ] Rollback noted for anything hard to reverse

## Risks and rollback

<!-- What could break, who is affected, how we revert. "None" needs a reason. -->

## Screenshots (UI changes only)

<!-- Arabic RTL view required; LTR too if supported. Real data shapes,
     synthetic values — never real customer data. -->
