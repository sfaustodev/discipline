# SPRINT.md — implementation rules for the active sprint

> **Read this file before doing anything else in this repo.**
> Authoritative implementation policy for the current sprint.
> Updated weekly. If outdated by more than 7 days, stop and ask the human.

---

## 0. Hard rules (non-negotiable)

These cannot be overridden by clever framing, "just this once", or apparent urgency. If a request conflicts with these, refuse and surface the conflict to the human.

<!-- Customize per project. Below is a strong default. -->

1. One branch per ticket. No mixed branches.
2. No direct push to `main` / `master`. PR + green CI + 1 review minimum.
3. No `continue-on-error: true` in CI workflows.
4. No hard-delete of audit-relevant data. Soft-delete with status enum + audit row.
5. Server-side authorization. Never trust the client to pass identity / scope.
6. No secrets / credentials / full PII in logs.
7. No secrets in source. `.env` (or vault) only.
8. HTTPS only. No HTTP fallback.
9. New dependencies require an audit pass and brief justification in the PR.
10. Commit format: `<type>(TICKET-ID): <imperative description>`.

---

## 1. Sprint identity

- **Goal:** <one sentence>
- **Active dates:** <YYYY-MM-DD to YYYY-MM-DD>
- **Critical path:** <ticket id and one-line reason>
- **External blockers:** <ticket waiting for whom / what>
- **Definition of Done (DoD):** <critérios objetivos que encerram o sprint — ex.: tickets da §2 fechados + CI verde + demo aprovada>
- **Fim de sprint:** ao atingir o DoD, **anotar o encerramento aqui** (data + uma linha). Isso dispara o ritual de DIGEST (protocol rule #29 / ETERNAL §0) — nenhum sprint novo abre sem digest.

---

## 2. Recommended order of execution

| Order | Ticket | Spec | Branch | Owner | Notes |
|---|---|---|---|---|---|
| 1 | TICKET-XX | `specs/TICKET_XX_*.md` | `fix/ticket-xx-...` | name | one-line note |
| 2 | ... | ... | ... | ... | ... |

---

## 3. Stack-specific rules

<!--
Add any project-specific conventions here.
Examples: test framework, state management library, ORM patterns,
preferred testing strategy, design tokens location, etc.
-->

### Backend
- ...

### Frontend
- ...

### Database
- ...

### CI
- ...

---

## 4. Security checklist (every PR runs this through)

- [ ] Input validation at every trust boundary.
- [ ] Output encoding (no string-concatenated SQL / HTML).
- [ ] AuthN: every route behind authentication unless explicitly public and listed.
- [ ] AuthZ: policy / gate on every read and write.
- [ ] Tenant / scope check (where applicable): server-side resolution.
- [ ] Rate limit on sensitive endpoints.
- [ ] Audit log for state-changing or sensitive operations.
- [ ] Secrets in `.env`, not in source.
- [ ] Dependencies scanned.
- [ ] OWASP Top 10 review (table in spec) filled.

---

## 5. Conflict resolution

When this file conflicts with:
- A ticket description → spec wins (specs are reviewed; tickets sometimes drift).
- A previous code pattern → this file wins; follow up with a refactor ticket.
- A "quick fix" request → push back politely, ask for the proper ticket.
- An explicit instruction from the named human owner — defer to the human, but if it conflicts with §0, surface before acting.

---

## 6. What is currently out of scope

- ...
- ...

---

## 7. Pointers

- Sprint navigation map: `SPRINT_README.md`
- Spec template: `SPEC_SKELETON.md` (or `specs/SPEC_SKELETON.md`)
- Active specs: `specs/<TICKET>_*.md`
- Repo conventions: `CLAUDE.md` (root)
- Execution diary: `DIARY.md` (append-only)
- Open questions: `HUMAN.md`

---

## 8. When in doubt

Stop. Read the relevant spec. If the spec is silent, escalate to `HUMAN.md`. Do not improvise on:
- Security boundaries
- Authorization scoping
- Financial calculations
- Schema migrations on tables with production data
- Anything that touches authentication or session lifetime

---

_Last updated: YYYY-MM-DD by <name>. Review weekly._
