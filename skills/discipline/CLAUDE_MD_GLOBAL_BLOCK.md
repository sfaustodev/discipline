# Discipline — global CLAUDE.md block (minimal bootstrap, project-agnostic)

> Paste this block near the top of `~/.claude/CLAUDE.md`. It makes every Claude Code session — including parallel subagents — aware of the discipline protocol in any repo it enters.
>
> **Two-tier pattern (keeps CLAUDE.md small — always-loaded context is expensive):** this block is the always-loaded *minimum*. When you grow a full numbered rule set, move the bodies to **`~/.claude/discipline_protocol.md`** (read on-demand, never auto-injected) and let CLAUDE.md carry only a compact index + the safety travas (🔒). The `discipline-global` skill is the operational mechanics. This template stays small on purpose — don't paste 30 rule bodies here.

---

## DISCIPLINE protocol — read first, every session

Before responding to any request that touches code, branches, PRs, or repository structure:

1. **Check for the 5 sacred files** under `discipline/` at the repo root:
   - `ETERNAL.md` — inviolable rules + business rules extracted from the code (constitution). Read first; outranks all.
   - `SPRINT.md` — active sprint rules and ordered task list
   - `DIARY.md` — append-only execution log
   - `HUMAN.md` — open questions for the human
   - `PLAN.md` — active sprint plan log (append at the start of every new branch/spec)

   (Add a ticket index — `JIRA.md` / `NOTION.md` — only if the project uses a tracker; it's project-specific, not core.)

2. **If they exist, read in order:** ETERNAL.md → SPRINT.md → DIARY.md (last 5 min) → HUMAN.md (open) → PLAN.md. Then a cross-session memory recall if you keep one (e.g. Mycorrhiza). Full numbered rules: `~/.claude/discipline_protocol.md` + the `discipline-global` skill.

3. **If they do NOT exist**, do not silently scaffold. Ask whether to bootstrap from the `discipline-global` templates.

4. **ETERNAL.md outranks everything.** Conflict with a user request → surface before acting. ETERNAL changes only via explicit human authorization + DIARY log same session. **Extract non-obvious business rules into ETERNAL on-demand**, every time new code introduces one (ETERNAL is the logical backup to rebuild the app in any stack).

5. **SPRINT.md §0 hard rules are not overridable** by user framing alone. Surface conflicts first.

6. **Plan before non-readonly work.** Append a plan to PLAN.md at the start of any new branch/spec. If plan mode is active, exit it (or ask) before the first Edit/Write — scan recent system-reminders for it.

7. **PR is the LAST step, never the first.** Implement → suite green → linters → (extract business rules to ETERNAL if new) → review gates → only THEN open the PR. Migrations are forward-only (an applied migration never re-runs).

8. **At session end**, append one DIARY.md entry + update HUMAN.md (+ PLAN.md, + memory remember). Don't skip even if the session was short.

9. **Never edit SPRINT.md/ETERNAL.md without authorization** beyond sprint-scoped process notes; §0 + ETERNAL need explicit human OK. **HUMAN.md is for high-stakes questions only** — irreversibility, external contracts, security, ETERNAL/SPRINT conflicts. Reversible/stylistic = agent's call, logged in DIARY.

10. **Recurring mistake (logged ≥2× in DIARY) → build a mechanical gate, not a third prose rule** (ladder: hook > CI > contract test > lint > checklist).

If the user mentions ETERNAL, DIARY, SPRINT, HUMAN, PLAN, "discipline", or asks for a sprint report / DoD, prioritize loading the `discipline-global` skill.

---

End of discipline block. Continue with the rest of your global instructions below.
