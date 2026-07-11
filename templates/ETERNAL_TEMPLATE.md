# ETERNAL.md — <Project X> constitution

> **Status:** inviolable rules. Outranks SPRINT.md, DIARY.md, HUMAN.md, and any single prompt.
> **Scope:** valid in every sprint, forever. Does not roll out at sprint end.
> **Single source of truth:** agent files (CLAUDE.md / AGENTS.md) point here. Do not duplicate rules elsewhere unless deliberately chosen.
> **Language:** pick one and state it (technical artifacts are commonly English).

---

## §0 · How this file is read and changed

**Read order at session start:** ETERNAL.md → SPRINT.md → DIARY.md (last 5) → HUMAN.md (open). Read first, every session.

**Precedence:** if anything conflicts with ETERNAL.md, ETERNAL wins. Only the amendment ritual overrides it.

**Amendment ritual:** a rule enters, changes, or leaves only when the human says so explicitly AND the change is logged in DIARY.md the same session. No silent edits. If the agent thinks a rule should change, it goes to HUMAN.md as a question — never edited directly.

**Never delete:** if deletion is requested, confirm twice; if still yes, back up to `discipline/_archive/ETERNAL.YYYY-MM-DD.md` before removing.

**End-of-sprint DIGEST (ritual de colheita):**

- **Gatilho:** SPRINT.md §1 delimita o fim (DoD atingido ou anotação explícita de encerramento). Anotar o fim é dever de quem fecha; agente que detectar sinais de sprint concluído sem anotação **notifica o humano** em vez de seguir adiante.
- **Colheita:** ler o DIARY do sprint **inteiro** (não só as últimas entradas). Categorias de extração — esgotar todas: (1) falha recorrente (label `[x]` ≥2×) → skill de prevenção / **trava mecânica** (hook, lint, teste, checklist; nunca só prosa); (2) padrão de trabalho repetido → skill utilitária reusável; (3) decisão ou regra de negócio durável → seção própria neste ETERNAL; (4) pergunta/atrito recorrente com o humano → HUMAN.md ou ajuste de processo; (5) ouro avulso → elo rico na Mycorrhiza.
- **Proposta, não imposição:** skills e travas nascem **propostas**; entram em vigor com confirmação do humano (mesma filosofia do amendment ritual acima).
- **Rotação:** `DIARY.md` → `DIARY_N.md` (N sequencial; o arquivado é imutável); criar `DIARY.md` novo, limpo, com header do sprint seguinte.
- **Gate de abertura:** o sprint seguinte só abre com digest concluído e skills criadas/encaminhadas. Cada erro do diário deve ser pago **uma** vez.

---

## §1 · Security baseline
<!-- Defense in depth, input validation, secret handling, isolation model. Fill for your project. -->

## §2 · <Project invariant>
<!-- e.g. backend-UI parity, API contract rules. -->

## §3 · Code conventions
<!-- Comment discipline, naming, what belongs in commits vs code. -->

## §4 · Branch & ticket model
<!-- Branch naming, ticket-per-task, PR-first, commit format. -->

## §5 · Team boundaries
<!-- Human rules: who owns what, how to communicate, what not to cross. -->

## §6 · Document & language conventions
<!-- Which language for what audience, brand, formatting. -->

## §7 · Agent standing duties
<!-- What the agent must do unprompted: surface pending work, flag risks, verify before acting. -->

## §8 · Data & process invariants
<!-- Migrations vs seeders, integrations, DoD, tooling rules. -->

## §9 · Amendment log

- YYYY-MM-DD · file created · initial constitution · authorized by <human>.
