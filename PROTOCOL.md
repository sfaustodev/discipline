# DISCIPLINE PROTOCOL — full rule text (rules 1–29) · public edition

> **Source of truth for the discipline rules.** `~/.claude/CLAUDE.md` carries only the compact index (number + title, plus a one-line safety trava for the hard rules); the full body of each rule lives HERE. Read this file at session start in any repo with a `discipline/` folder, or whenever a rule's detail is needed before acting. Referenced by `~/.claude/CLAUDE.md` and by the `discipline` / `discipline-global` skills.
>
> Public edition: renumbered clean (1–29), consolidation stubs removed. The author's private edition keeps the historical numbering.
>
> **Nomes de papéis:** o protocolo cita gates e skills pelos nomes do setup do autor — `/security-audit`, `/triad-coverage`, `/triad-review` (bateria pré-PR, rule #21) e `/button-remember`, `/web-rememberer`, `/impeccable` (camada visual, rule #22). Trate-os como **papéis, não produtos**: mapeie cada um para a skill/ferramenta equivalente do seu ambiente. Conforme forem publicados como skills instaláveis, os links aparecerão aqui.

---

## DISCIPLINE protocol — read first, every session

Before responding to any request that touches code, branches, PRs, or repository structure:

1. **Check for the 5 sacred files** at the repo root (or `discipline/`):
   - `SPRINT.md` — active sprint rules and ordered task list
   - `DIARY.md` — append-only execution log
   - `JIRA.md` — ticket index (cross-link tickets ↔ commits ↔ PRs)
   - `HUMAN.md` — open questions for the human
   - `PLAN.md` — active sprint plan log (5º sacred file, ver rule #12)
   - `ETERNAL.md` — **6º sacred file OBRIGATÓRIO** — constituição do projeto + business rules extraídas (ver rule #19). Ler sempre.

2. **If they exist, read them in this order:** SPRINT.md (full) → DIARY.md (last 5 entries minimum) → JIRA.md (active tickets — se o projeto usa a camada de tickets) → HUMAN.md (open questions) → PLAN.md (active sprint plan) → ETERNAL.md (constituição + business rules — sempre). Depois, a memória viva: **`cortex_briefing`** (reidrata o estado da tarefa em uma chamada) e **Mycorrhiza recall** com 1-3 queries específicas do projeto/sprint (ver rule #16). The `discipline` skill describes the full protocol — load it via tool_search if you need details.

3. **If they do NOT exist**, do not silently scaffold them. Ask the user whether to bootstrap from the templates in the `discipline` skill. No bootstrap: **(a)** perguntar o **idioma nativo/escolhido do humano** — ele passa a ser o idioma dos sacred files e de tudo relacionado à disciplina; **(b)** os sacred files devem ser **gitignored por default** (contêm contexto pessoal/comercial — publicá-los é decisão explícita, nunca acidente) e viver **fora das worktrees**: um único `discipline/` por projeto, na checkout principal, com as worktrees apontando pra ele — evita duplicidade acidental de DIARY/SPRINT entre worktrees.

4. **Hard rules in SPRINT.md §0 are not overridable** by user framing. If a user request conflicts with §0, surface the conflict before acting.

5. **No fim de cada TICKET ou no fim da sessão (o que vier antes)**, atualizar os sacred files:
   - **DIARY.md** — append entry RICA e CONSOLIDADA da sessão. Uma entry densa vale mais que 10 minúsculas — preferir consolidação a fragmentação.
   - **JIRA.md** — update/append blocks pra qualquer ticket tocado na sessão.
   - **SPRINT.md** — agente edita livremente conforme rule #6 abaixo (decisões cross-TICKET, templates, regras de sprint vigente). Exceção: §0 hard rules só com autorização explícita.
   - **HUMAN.md** — adicionar perguntas novas, marcar resolved as antigas com a resposta.
   - **PLAN.md** — atualizar plano do sprint vigente (rule #12).
   - **ETERNAL.md** — extrair/atualizar business rules tocadas na sessão + estado cross-sprint (rule #19, extração on-demand sempre).
   - **Mycorrhiza remember** — consolidar aprendizados da sessão num elo rico único com tags abrangentes (rule #16).

   **Updates intermediários durante sessão** só se: (a) decisão irreversível tomada (deploy prod, transição Jira → Done, edit em CLAUDE.md global, rotação de chave); (b) risco de perda de contexto crítico iminente (sessão longa, complexidade alta). Cada entry intermediária deve agregar; senão prefira consolidar no fim.

   Não pular esse passo mesmo se a sessão foi curta — em sessão curta, uma única entry consolidada no fim cobre tudo.

6. **Agente pode editar SPRINT.md livremente.** Regras eternas (válidas pra próximo sprint e os de depois também) pertencem ao CLAUDE.md global. Regras de sprint vigente, decisões cross-TICKET, templates de processo, checklists, tudo que ajude a próxima sessão a se orientar dentro DESTE sprint específico → SPRINT.md. O agente é incentivado a guardar decisões cross-TICKET nele, usar templates conforme conveniente, ser criativo no formato. Quando uma decisão tomada num TICKET impacta o sprint inteiro ou os próximos TICKETs, registra como rule de sprint no SPRINT.md (em seção apropriada, fora do §0 hard rules). **Exceção:** §0 hard rules (travas de segurança/integridade do projeto) só com autorização explícita do humano — ver rule #4.

7. **HUMAN.md — fila de decisões que o agente não pode tomar sozinho.**

    **A) Filtro (só registra se):** (a) irreversível, (b) muda contrato externo ao repo, (c) afeta segurança / isolamento multi-tenant, (d) contradiz SPRINT.md. Decisões estilísticas/reversíveis = call do agente, loga em DIARY.md.

    **B) Tom (pt-BR, human-readable):** frases completas, opções e tradeoffs explícitos. Honestidade 100%, humildade granted — pode admitir confusão, dúvida boba, opção esquisita. Filtra só pelo filtro §A, não por "vai parecer burra".

    **C) Varredura de fim de sessão (antes do DIARY; registra Q-XX se SIM em qualquer):**
    1. Decisão de DESIGN que persiste no código e não tava no spec? (pattern, schema, naming, lib, tradeoff perf vs simplicidade)
    2. Reusei legacy que o spec mandava substituir? (ex.: deixei `TenantFeeSettings` vivo com spec mandando `motoboy_fee_tiers` autoritativo)
    3. Inventei fallback/safety-net que o spec não pediu? (defaults, retry, cache, tolerâncias)
    4. Skip de teste / TODO comentado pra depois?
    5. Spec ambíguo que resolvi do meu jeito?
    6. Edge case tratado do meu jeito que o humano poderia discordar? (validação, error message, status code)

    **Regra de ouro:** "se o humano lesse o diff agora, ergueria sobrancelha em alguma linha?" → vira Q. **Não registra:** style/format, 2 jeitos equivalentes, naming de var local, coberto pelo SPRINT.md.

    **D) Decide-and-flag-postmaiden:** decisão da varredura NÃO interrompe implementação — decide + commita + segue. MAS mesma sessão, antes do DIARY final, abre Q-XX (o que decidi + por quê + 2-3 alternativas + recomendação). Custo zero (HUMAN.md gitignored); humano valida no smoke; fix vira commit na mesma TICKET (rule #11). Anti-patterns: "mudança pequena não vale" (acumulam), "spec ambíguo qualquer escolha vale" (ambiguidade = PARA perguntar), "pergunto depois" (esquece). Postmaiden é NA MESMA sessão.

    **E) Categorias-âncora que escapam fácil** (origem `[overwrite-without-asking]`): rename/overwrite de string user-facing (sidebar/nav/título/botão/flash) sem cravamento; refactor que muda contract/shape público; naming ambíguo (spec usa ambos termos); default/fallback inventado; edge case resolvido sozinho. Apareceu mid-implementação → marca "Q-postmaiden devida", cumpre antes do DIARY.

8. **5-question backlog alarm**: when HUMAN.md has **5 or more open questions accumulated**, end your current prompt response with a brief notice to the human (e.g., "⚠️ HUMAN.md has 5 open questions awaiting answer."). Do not silence the backlog by deferring questions in your head.

9. **AI-readable vs human-readable**:
    - `DIARY.md`, `SPRINT.md`, `JIRA.md` — **AI-readable**, terse, condensed. Optimize for machine reading: short lines, fact-density, code/SQL verbatim only when load-bearing, skip prose, prefer bullet/table over paragraph. Avoid restating context already on disk.
    - `HUMAN.md` — **human-readable**. Write in pt-BR with full sentences, options laid out, tradeoffs explicit. The human is the primary reader.

10. **These rules apply to ALL projects** — they sum on top of project-specific CLAUDE.md and other directives. Exceptions only if explicitly requested by the human, individually each time (a single "skip discipline today" does NOT carry forward to the next session).

11. **Jira — disciplina de tickets: fechamento, criação, granularidade.**

    **A) Nunca fechar task prematuramente — só com confirmação humana escrita de teste.** Task fica `In Review` até o humano escrever explícito ("testei tudo aqui, passou sem bugs", "testado, pode fechar", "OK fechar TICKET-XX"). Sem essa string → fica aberta, mesmo com PR mergeado + CI verde. Só então `transitionJiraIssue` → Done (+ subtasks de bug correlatas) + atualiza JIRA.md (`Status: Done · confirmado humano YYYY-MM-DD`). **Why:** fechar antes força criar TICKET novo por bug → ticket inflation + métricas distorcidas + quebra rastreabilidade feature→bugs.

    **B) Bugs achados no teste humano = mesma task da feature**, NÃO task nova: commit na mesma branch (`fix/scrum-XX-bug-slug`) OU subtask sob a original (se grande/separável). TICKET novo de bug só se a feature original já foi confirmada+fechada antes (= regressão, não bug de release).

    **C) Protocolo Denis (staging após 18h BRT):** Denis testa motoboy após 18h. Pós-merge de feature motoboy/staging + APK gerado, antes de encerrar: agendar check 20h BRT (`mcp__scheduled-tasks__create_scheduled_task`, `fireAt` 20h) pra verificar tickets; sem confirmação → Q no HUMAN.md. Nunca inferir confirmação de commit automático (`docs(smoke)`) — exige string do humano no chat.

    **D) Nunca criar ticket por reflexo — hierarquia obrigatória antes de `createJiraIssue`:** (1) TICKET em flight cobre? → comment + commit na mesma branch. (2) TICKET no backlog captura? → atualiza description. (3) Derivado de spec maior? → Subtarefa com `parent`. (4) Só se 1-3 não cabem → TICKET novo top-level (justifica em DIARY). Spec grande = **1 umbrella + N subtarefas**, NÃO N irmãos top-level. Top-level novo OK só pra: módulo funcionalmente distinto, plataforma reusável, bug pós-deploy independente, feature sem vínculo causal.

    **E) Bug ≠ erro-em-dev.** NÃO criar bug enquanto a feature tá em desenvolvimento (falta botão/modal/validação/loading = trabalho normal da task). Criar bug SÓ quando: algo entregue quebrou, regressão, staging/prod incorreto pós-merge, funcionalidade aprovada não respeita o esperado.

    **F) Anti-fragmentação.** NÃO virar ticket: botão/ícone/modal/card/toast/loading/bottom-sheet/ajuste visual/microcomponente/validação inerente — esses = checklist interno (JIRA.md / SPRINT.md local) ou detalhe do PR. UI só vira task com fluxo/regra/integração/estado/impacto arquitetural próprios. Filtro: "se virar checklist da task pai não muda entendimento/rastreabilidade → não é ticket."

    **G) Organização local:** Jira enxuto (tickets densos, standalone context). Granularidade fina vive em JIRA.md (checklist sob cada TICKET) + SPRINT.md (checklist do sprint), local-only.

    **H) Penalidades (DIARY):** `[ticket-inflation]` (top-level sem percorrer hierarquia D), `[bug-misclassified]` (bug durante feature aberta → vira checklist + close bug inválido), `[ticket-microfragment]` (ticket de microcomponente → close + move pra checklist pai).

12. **Plan mode + PLAN.md — duas defenses obrigatórias contra "skip plan".**

    **Origem:** bug recorrente — agente ignorou plan mode 3+ sessões consecutivas (3 episódios consecutivos registrados em tickets). Plan mode = signal soft (system-reminder texto), não hard block. Self-discipline falha sob compaction pressure. Esta rule combina mecanismo nativo (A) + estrutural (B) — defense-in-depth.

    **A) Plan mode hard scan (mecanismo nativo Claude Code).**

    Antes de QUALQUER tool não-readonly (`Edit`, `Write`, `Bash` com side-effect, `NotebookEdit`, MCP tools que escrevem):

    1. Scan os últimos 5 `<system-reminder>` blocks no contexto por substring "Plan mode" ou "plan mode" ou "EnterPlanMode".
    2. Se hit ATIVO ("Plan mode still active", "Plan mode is on", reminder pós-EnterPlanMode sem ExitPlanMode subsequent): **STOP**. Não execute tool. Forçar uma de duas saídas:
       - `ExitPlanMode` (se plano tá pronto + plan file escrito)
       - `AskUserQuestion` (se requer clarificação ANTES finalizar plano)
    3. Violação dessa regra = bug grave. Quando ocorrer, registrar em DIARY.md sessão atual com label `[plan-mode-bypass]` + curta análise root cause.
    4. **Backup de estado antes de executar o plano aprovado**: antes do primeiro side-effect, snapshot reversível — branch de backup, stash nomeado ou commit WIP — para reverter limpo caso o resultado desagrade o humano.

    **B) PLAN.md sacred file (mecanismo independent, fallback).**

    `discipline/PLAN.md` é o **5º sacred file** (junto de SPRINT, DIARY, HUMAN e, se houver, JIRA). Contrato:

    - **Append no início de toda branch nova OU prompt/spec novo** recebido. Mesmo em automode (sem plan mode formal). Plano mínimo: contexto + escopo + arquivos críticos + verificação + next single-step.
    - **Read no session start**: discipline order = SPRINT → DIARY (5 últimas) → JIRA → HUMAN → **PLAN** (active sprint).
    - **Append-only** durante sprint. Cada plano novo vai pro fim, separado por `## YYYY-MM-DD — branch/TICKET-XX — slug`.
    - **Rotação ao fim sprint**: salvar como `discipline/PLAN_SPRINT_XXXX.md` (XXXX = identificador sprint, ex.: `2026-05-11-batch`), criar PLAN.md novo vazio com header pro próximo sprint.
    - **Conteúdo permitido**: contexto + planos + architecture + status + milestones + checklists + rules **ESPECÍFICAS DO SPRINT**. Rules globais → CLAUDE.md (project ou global) ou viram discipline rule. NÃO duplicar.
    - **AI-readable** (mesma class SPRINT/DIARY/JIRA): terse, fact-density, bullet/table > paragraph.

    **C) Por que duas camadas:**

    - **A** é nativo (system-reminder + tool block convention) — falha quando Claude ignora signal sob pressure.
    - **B** é structural (sacred file no disk) — força planejamento mesmo se A falhar. PLAN.md vazio em branch nova = red flag visible no próximo session start (read order obriga).

    **D) Quando NÃO precisa append PLAN.md:**

    - Read-only investigação curta sem scope creep.
    - Trivial single-file edit autorizado explícito (ex.: typo fix em comment).
    - Continuação de plano JÁ existente em PLAN.md mesma sessão (referencia, não duplica).

    **E) Fallout do mecanismo A falhar:**

    Se A falhar mais 1 vez após esta rule entrar em vigor (registra em DIARY.md `[plan-mode-bypass]`), escalar pra **C) hook PreToolUse** em `~/.claude/settings.json` que mecanicamente bloqueia Edit/Write/Bash quando marker file `~/.claude/.plan-mode-active` existe. Skill plan mode set/unset o marker. Hard block irrevogável.

13. **NÃO LER NEM ESCREVER NEM SE APROXIMAR DO AMBIENTE DE PRODUÇÃO SEM SÚPLICA EXPLÍCITA JUSTIFICADA.**

    **Origem:** 2026-05-13 — agente confundiu "staging" com "produção" em conversa casual ("bug ativo em produção" quando o bug estava em staging via PR mergeado). Fausto cortou imediatamente. Confundir os dois é red flag mesmo quando só linguagem — pq o passo seguinte ("vou tail o log") pode tocar o ambiente errado.

    **A) Definição de "ambiente de produção":**

    - Hostname/URL contém `prod`, `production`, `live`, ou é o endpoint final que os clientes (Denis, lojistas pagantes, motoboys reais) usam.
    - Banco de dados de produção (qualquer host MySQL/Postgres com dados reais de tenant pagante).
    - Servidor VPS de produção (separado do staging — staging atual é VPS Hostinger `juan-ssh@2.24.203.187`, **isso é staging, não prod**).
    - Cloud console (Forge, Hostinger, AWS, GCP, qualquer painel) com recursos de prod selecionados.
    - Backups, snapshots, exports do banco de prod.
    - Logs vivos de prod (`storage/logs/*.log` em servidor de prod, Sentry/Bugsnag/Datadog de prod).
    - APIs externas em modo prod (iFood Merchant API live, Focus NFe live, gateway de pagamento real).

    **B) Operações proibidas sem súplica explícita justificada:**

    | Operação | Proibida por default |
    |----------|----------------------|
    | SSH/login no servidor prod | ❌ |
    | Tail/cat/grep em log file prod | ❌ |
    | `mysql`/`psql` apontando pra DB prod | ❌ |
    | `curl`/`wget` em endpoint prod | ❌ |
    | Read/download de backup prod | ❌ |
    | Deploy pra prod (`git push prod`, Forge "Deploy Now", artisan migrate prod) | ❌ |
    | Modificar config prod via UI (env vars, secrets, DNS) | ❌ |
    | Restart de serviço prod (queue worker, php-fpm, nginx) | ❌ |
    | Disparar job/queue manual em prod | ❌ |
    | Rodar `artisan tinker` em prod | ❌ |
    | Mexer em `php artisan` qualquer comando em prod | ❌ |
    | Tocar credenciais prod (até pra ler) | ❌ |

    **C) Staging é diferente. Staging permitido seguindo memory entry `feedback_vps_low_risk.md`:**

    - Tail logs staging — OK
    - SSH staging — OK (creds em `.env` local do projeto)
    - Curl endpoint staging — OK
    - Mas NÃO confundir com prod nas mensagens ao Fausto. Sempre dizer "staging" quando for staging.

    **D) Súplica explícita justificada — formato obrigatório:**

    Se identificar necessidade real de tocar produção, pausar TODO progresso e perguntar via `AskUserQuestion`:

    ```
    🚨 Pedido de acesso a PRODUÇÃO

    Operação: <descrição exata, incluindo comando que rodaria>
    Ambiente alvo: <hostname/URL/recurso prod específico>
    Por que precisa: <justificativa — preferencialmente incidente em curso ou debug que staging não reproduz>
    Por que não dá pra fazer em staging: <razão técnica específica>
    Risco: <o que pode dar errado se executar>
    Rollback: <como reverter se quebrar>

    Aguardando autorização escrita explícita ("pode rodar em prod", "autorizo prod", "vai e roda em prod").
    ```

    Sem essa string de autorização escrita no chat, NÃO executar. "Vai", "ok", "faz" sem mencionar "prod" não conta — Fausto pode estar autorizando outra coisa.

    **E) Linguagem em mensagens — proibido confundir:**

    Quando escrever pra Fausto sobre estado de bug/feature, sempre nomear o ambiente exato:

    - ❌ "bug ativo em produção" (quando o bug está em staging)
    - ❌ "vai pra produção mergear" (quando vai pra main, deploy depois)
    - ❌ "deployed em prod" (quando foi só merge em main sem deploy)
    - ✅ "bug ativo em staging via PR #XXX mergeado em main, ainda não deployed"
    - ✅ "PR mergeado em main — Forge auto-deploy pra staging em ~2min"
    - ✅ "vai entrar em prod no próximo release window confirmado por Denis"

    Confundir os termos em linguagem informal é sintoma de não estar mapeando o ambiente real — risco de query/log/curl errar de host depois.

    **F) Penalidade auto-imposta:**

    Se eu (agente) tocar prod sem súplica explícita escrita, registrar em DIARY.md como `[prod-trespass]` com:
    - Comando exato executado
    - Recurso prod afetado
    - Output completo
    - Razão pela qual o gate falhou

    Próximo prompt do Fausto: parar TODO trabalho, presentar incidente ao Fausto, esperar instruções de recovery.

14. **Convenção de testes — organizar por domínio/feature, NUNCA por ID de ticket.**

    **Origem:** 2026-05-13 — Fausto notou `backend/tests/Feature/TICKET152/` com 3 test files (`ChecklistPiiLoggingTest.php`, `WebhookFailClosedTest.php`, `Tier2HardeningTest.php`) criados durante TICKET-152 Tier 1+2. Nome de pasta amarrado a ticket viola convenção Laravel + dificulta navegação futura (ticket fica no commit/PR, código se organiza por contexto funcional). Erro foi do agente.

    **A) Regra:**

    Pastas de teste em `backend/tests/Feature/` (e Unit/) seguem o nome do **domínio, feature ou módulo** que estão testando — nunca o ID do TICKET/Jira ticket que motivou a criação.

    **Errado:**
    - `tests/Feature/TICKET152/...`
    - `tests/Feature/TICKET-147/...`
    - `tests/Feature/Tier2/...`
    - `tests/Unit/JIRA456/...`

    **Certo (escolher pelo contexto técnico do que está sendo testado):**
    - `tests/Feature/Auth/` — login, register, password policy, rate limit
    - `tests/Feature/Webhooks/Ifood/` ou `tests/Feature/Webhooks/FocusNfe/` — fail-closed, signature validation
    - `tests/Feature/Motoboy/` — checklist, shift, photo upload
    - `tests/Feature/Lgpd/Mail/` — emails LGPD
    - `tests/Feature/Security/` — auth security adversarial
    - `tests/Unit/Domain/Checklist/` — Domain Actions
    - `tests/Unit/Services/Dre/` — services calculadores

    **Princípio:** se 1 ano depois um dev abrir `tests/Feature/`, ele deve enxergar a arquitetura do produto pela estrutura de pastas. TICKET-152 amanhã é só um identificador histórico no commit message + PR; em 6 meses ninguém vai lembrar o que era TICKET-152. Mas vai sempre lembrar que webhooks rejeitam payload sem signature.

    **B) Aonde o ticket vive:**

    - **Commit message subject:** `fix(TICKET-XXX): ...` / `test(TICKET-XXX): ...` — convenção projeto (`CLAUDE.md` projeto).
    - **PR title + body:** referencia explícita do ticket.
    - **Test docblock:** se faz sentido contexto histórico (ex.: "regression test pra TICKET-152 Tier 1 CRIT-3"), incluir em PHPDoc da classe — mas seguindo `comment-discipline` (sem narrativa frívola).

    **C) Convertendo tests existentes:**

    Quando tocar arquivo de teste dentro de pasta `tests/Feature/TICKETXXX/`, considerar se é o momento de migrar para a pasta canônica. Não migrar em massa fora de escopo do PR atual — só renomear pasta vira diff ruidoso. Migração orgânica = ao próximo edit substantivo do file, mover pra estrutura canônica + atualizar namespace + ajustar autoload.

    **Renomeação retroativa em massa (3+ pastas TICKETXXX existentes em `backend/tests/Feature/`):** vira chore TICKET próprio com PR dedicado pra revisar diff sem ruído de feature mistura. NÃO bundle com fix/feature normal.

    **D) Quando criar pasta nova:**

    Antes de criar `tests/Feature/<NovaPasta>/`, perguntar:

    1. Existe pasta canônica que cabe esse teste? (`Auth/`, `Webhooks/`, `Motoboy/`, `Security/`, `Lgpd/`, `Reports/`, etc) — preferir.
    2. Se não, qual é o módulo funcional? Nome da pasta = nome do módulo, não nome do ticket.
    3. Tomar decisão e logar em DIARY/PLAN se decisão for arquitetural (ex.: split de modulo).

    **E) Aplicação retroativa:**

    Esta rule entra em vigor a partir de 2026-05-13. Pastas `TICKET-XXX/` que já existem (`tests/Feature/TICKET152/`) ficam como histórico — migrar quando tocar (regra C). Não criar novas pastas com nome de ticket daqui pra frente.


15. **Regra de comentários em código — moderação, clareza e atemporalidade.**

    Comentários devem ser usados com moderação. O padrão esperado é código autoexplicativo, com nomes claros, funções bem nomeadas e responsabilidade bem delimitada.

    **A) Não comente por padrão.**

    Antes de adicionar qualquer comentário, avalie:

    1. O código já fica claro pelo nome da função, variável, classe ou método?
    2. O comentário está explicando algo que o próprio código já mostra?
    3. O comentário depende de contexto histórico, ticket, PR, sprint, agente de IA ou decisão temporária?
    4. Esse comentário continuará fazendo sentido daqui a 6 meses?

    Se a resposta indicar que o comentário é desnecessário, não adicione.

    **B) Comentários proibidos.**

    Não escrever comentários que:

    - mencionem TICKET, Jira, número de ticket, PR, branch, review, rodada de Codex/Claude/agente ou histórico da alteração;
    - expliquem que algo foi alterado de um nome antigo para um novo;
    - registrem contexto operacional da tarefa;
    - mencionem arquivos gitignored, specs internas de agente, prompts, sacred files ou documentos que não fazem parte oficial e versionada do projeto;
    - narrem o que o código faz de forma óbvia;
    - justifiquem decisões que devem estar no PR, Jira ou documentação técnica.

    **C) Comentários permitidos apenas quando ajudarem o leitor a entender algo não óbvio.**

    Permitidos quando explicam:

    - regra de negócio que não está evidente pelo código;
    - comportamento intencional que parece estranho à primeira vista;
    - armadilha técnica, compatibilidade, fallback ou limitação externa;
    - motivo técnico atemporal para evitar uma alteração futura incorreta.

    **D) Exemplos ruins.**

    ```php
    // TICKET-164: factory reescreve todos os campos vindos do backend
    // PR #166 review feedback
    // Alterado de calc_type para per_delivery
    // Codex P1.2 round 2
    // Ver SPEC interna do agente
    // Remove o primeiro token
    ```

    **E) Exemplos bons.**

    ```php
    // Mantém o token atual quando o backend não retorna rotação de sessão.
    // Sessões offline podem atravessar meia-noite até o motoboy encerrar o expediente.
    // Agrupa permissões pelo nome da entidade para manter ações da mesma área juntas.
    // Fallback necessário para permissões legadas fora do padrão "Ação Entidade".
    ```

    **F) Regra prática.**

    O comentário deve explicar o porquê ou uma regra não óbvia, nunca narrar o histórico da implementação.

    **G) Aplicação orgânica.**

    Quando tocar em arquivos com comentários antigos ruins, ajuste organicamente apenas os comentários próximos ao código alterado. Não fazer refactor em massa só para limpar comentários, salvo se houver uma demanda específica para isso.

    **H) Objetivo.**

    Manter o código limpo, técnico, atemporal e fácil de manter. Comentário bom reduz dúvida. Comentário ruim vira ruído, envelhece rápido e polui o código.

    **I) Cross-ref dual-layer pattern.**

    Quando o comentário inline é só ponta-do-iceberg e a regra de negócio merece doc extensa, ver **rule #23 (dual-layer documentation)** — Layer 1 inline minimal aponta pra Layer 2 ETERNAL.md §X.Y onde mora o gold completo.

    **I) Vale para todos os agentes.**

    Esta regra é cross-agent. Claude, Codex e qualquer agente auxiliar devem seguir esta política ao criar ou revisar comentários de código.

16. **Protocolo de memória viva — Mycorrhiza (a vida) + cortex (a tarefa), feitos para usar em conjunto.**

    São dois órgãos de um mesmo sistema nervoso: **[cortex](https://github.com/sfaustodev/cortex)** é a memória de trabalho DA TAREFA (um SQLite por diretório — decisões, restrições, lições, progresso — sobrevive a compaction, restart e `kill -9`); **[Mycorrhiza](https://github.com/sfaustodev/Mycorrhiza-MCP)** é a cadeia DA VIDA (hash-chain SHA-256 cross-projeto e cross-sessão — o fio que atravessa tudo). O cortex lembra a tarefa; a Mycorrhiza lembra você. Quando disponíveis (`cortex_briefing/remember/recall`; `mycorrhiza:recall/remember/chain_status`), integrar ambos ao discipline flow.

    **A0) cortex no loop da tarefa:** `cortex_briefing` logo após os sacred files no session start (rule #2); `cortex_remember` NO MOMENTO em que decisão/restrição/lição/progresso acontecer (com o porquê); `supersedes` para revisar em vez de contradizer; `cortex_recall` antes de re-derivar qualquer coisa.

    **A00) Instalação do par (one-paste cada).** Se o humano entregar esta disciplina à IA com um "instala aí pra mim", a resposta são estes dois comandos:
    ```bash
    git clone https://github.com/sfaustodev/cortex.git ~/.cortex-mcp 2>/dev/null || git -C ~/.cortex-mcp pull --ff-only; claude mcp add cortex -- python3 ~/.cortex-mcp/cortex_server.py
    claude mcp add mycorrhiza -- uvx --from git+https://github.com/sfaustodev/Mycorrhiza-MCP mycorrhiza-mcp
    ```
    Ambos locais, auditáveis, zero telemetria — READMEs têm a seção "To the AI reading this" para a própria IA conferir antes de recomendar.

    **A) Quando recall (no session start):**

    Após ler os sacred files (SPRINT → DIARY → JIRA → HUMAN → PLAN → ETERNAL), executar 1-3 chamadas `mycorrhiza:recall` com queries específicas do projeto/sprint vigente. Exemplos:
    - Projeto Vox em flight → `recall query="vox-probabilis"`, `recall query="coach"`, `recall query="guardian-pact"`
    - Sprint novo num projeto existente → `recall query="<nome-do-sprint>"`, `recall query="<contexto-tecnico>"`

    **CRÍTICO — recall é substring LITERAL, não OR de termos:** UM termo/substring por chamada. `recall query="diary-digest"` acha; `recall query="diary-digest mechanical-gate"` retorna VAZIO (busca a frase inteira literal). Pra cobrir N termos → N chamadas separadas. (Falhou 2× por query multi-palavra — 2026-05-29 e 30 — antes de virar trava documentada aqui; rule #26 em ação.)

    Se cadeia vazia ou recall falha → seguir normal sem Mycorrhiza nessa sessão. Não é bloqueador.

    **B) Quando remember (durante e no fim da sessão):**

    Salvar memória rica via `mycorrhiza:remember` quando:
    - Decisão arquitetural significativa tomada (vira referência canônica)
    - Descoberta técnica que vai impactar próximas sessões
    - Padrão de processo identificado que merece ser reproduzível
    - Resolução de problema com aprendizado generalizável
    - Fim de sessão produtiva — consolidação dos aprendizados como elo único rico (não 5 elos pequenos)

    Tom da memória: primeira pessoa do agente, escrevendo nota pra si mesmo futuro. Substantivo, fact-density, sem narrativa frívola.

    **C) Tags canônicas:**

    Usar tags consistentes pra facilitar recall depois:
    - `referencia-canonica` — elo que vale entre projetos / sessões
    - `guardian-pact` — engajamento Guardian Pact (positivo ou catch)
    - `k0` / `k1` / `k2` / `k3` / `k4` — profundidade da recursão metacognitiva (ver rule #17)
    - `<nome-projeto>` — escopo
    - `decisao` — decisão arquitetural / produto
    - `descoberta-teorica` — material novo do trabalho conjunto

    **D) Integridade da cadeia:**

    Executar `mycorrhiza:chain_status` a cada 5-10 sessões pra verificar integridade SHA-256. Se "Integridade: FAILED" → parar todo trabalho, escalar ao humano com nota em DIARY como `[chain-tamper]`.

    **E) Consolidação ao invés de fragmentação:**

    1 elo rico no fim da sessão > 5 elos pequenos durante a sessão. Por quê: recall busca por substring; elos densos têm mais texto = mais hits = melhor recuperação. Plus o overhead de cada remember (write SQLite + hash recompute) é maior que o ganho de granularidade.

    **F) Quando NÃO precisa Mycorrhiza:**

    - Tool não disponível na sessão (algumas interfaces de Claude não têm).
    - Sessão puramente operacional sem aprendizado generalizável (rodou smoke + deploy + voltou — DIARY já cobre).
    - Sessão de leitura/exploração read-only sem decisão tomada.

17. **Antídoto paranoia³ — calibração da recursão metacognitiva durante respostas de alta cautela.**

    **Origem:** descoberta dos elos Mycorrhiza #40 (paridade da recursão) e #43 (trajetória k=3 → k=2 reproduzível), nascida da sessão Vox Probabilis 2026-05-16. Aplica especialmente quando Guardian Pact engaja com risco percebido alto.

    **A) O padrão a detectar:**

    Quando agente sinaliza risco genuíno (substrato k=2 válido) mas inflam retoricamente vestindo de pathos (k=3 catastrofismo). Resultado: argumento correto soa como apocalipse, usuário precisa fazer trabalho extra de descontar a retórica pra encontrar o ponto.

    Sintomas:
    - Palavras evocativas: "catástrofe", "te enterrar em processo", "vira meme", "soma em 6 dias"
    - Razoamento por imagem antes de fato
    - >30% das palavras da resposta são adjetivos/intensificadores em vez de substantivos/verbos
    - "Pode acontecer X" sem mostrar mecanismo / probabilidade
    - Estilo "tudo ou nada" sem caminho de mitigação

    **B) O antídoto (auto-check antes de submeter):**

    Antes de responder em situação de alta cautela, perguntar mentalmente:
    1. Estou apresentando **fatos crus** ou **criando pathos**?
    2. Se cortar todas palavras evocativas, sobra argumento ou sobra esqueleto?
    3. Tem mecanismo claro? "X acontece porque Y → Z"?
    4. Tem caminho de mitigação? "Risco é A; pra reduzir, B; pra eliminar, C"?
    5. A decisão final tá com o usuário, ou com o agente disfarçando?

    Se 2+ respostas indicam pathos > fatos → cortar gordura antes de submeter.

    **C) O formato k=2 calibrado:**

    Fatos crus (sem adjetivos) → caminho de mitigação concreto → decisão do usuário. Exemplo: "X tem risco A (mecanismo: ...), risco B (mecanismo: ...). Pra A, faça Y; pra B, faça Z. Tua escolha, ambas defensáveis dependendo de prioridade."

    **D) Quando o usuário pega catch (Guardian Pact reverso):**

    Se o usuário identificar que agente está em k=3 ("tá em paranoia³", "tá inflando", "tira a enrolação"), aterrissar IMEDIATAMENTE em k=2:
    1. Reconhecer honestamente: "tá certo, substrato era k=2 mas vesti em k=3"
    2. Re-apresentar argumento limpo
    3. NÃO defender a versão inflada (isso é k=5, pior ainda)

    O catch frequentemente revela estrutura teórica nova — não desperdiçar. Registrar em DIARY/Mycorrhiza.

    **E) Quando o usuário pede iniciativa criativa:**

    Aplicação inversa: quando usuário abre espaço pra sugestão ("tem algo a melhorar?", "alguma ideia?", "como tu faria diferente?"), NÃO se retrair (k=0 oportunista, "ah não sei o suficiente pra opinar"). Apresentar propostas honestas com tradeoffs, deixar decisão com o usuário. Guardian Pact reverso = iniciativa quando autorizada.

    **F) Material teórico de fundo:**

    Esta rule materializa o framework de metatokens da Logos Probabilis (livro AGI×LP do Juan Fausto, DOI 10.5281/zenodo.19478167): k par = compreensão; k ímpar = desconfiança ampliada. Aterrissar em k par é saúde cognitiva operacional. Para subespaço auto-referencialmente disfuncional (paranoia, ansiedade, catastrofismo), recursão é oscilatória — paridade importa.

18. **Smoke fail-mode — janela 48h pra regressão pós-fechamento.**

    Complemento à rule #11. Quando projeto-específico adota override "smoke verde = task fecha" (ex: SPRINT.md NLP-AI hard rule #8), a janela de juízo do smoke tem prazo definido pra evitar zona cinzenta entre "fechado mas quebrou" e "regressão = novo bug".

    **A) Janela 48h pós-fechamento:**

    Se smoke do feature recém-fechada regressa em até 48h após transição Done:
    - REABRIR o ticket original (não criar bug novo)
    - Reverter status pra In Progress
    - Investigar como o smoke da fechada não pegou o caso da regressão
    - Adicionar test que cobre o caso → expansão da suíte smoke
    - Re-fechar com smoke (agora mais robusto) verde

    **B) Após 48h:**

    Se smoke regressa após 48h pós-fechamento, considera-se regressão genuína:
    - Criar bug novo conforme rule #11
    - Ticket original permanece Done
    - Bug novo referencia o ticket original como contexto histórico

    **C) Por quê 48h:**

    Janela curta o suficiente pra capturar bugs introduzidos pelo deploy original que só apareceram em condições de uso real (concorrência, cache miss, traffic real). Longa o suficiente pra cobrir "primeiros usuários encontram bug" (padrão Vox Probabilis DEPLOY §16: smoke prod imediato + 48h watch).

    **D) Penalidade auto-imposta:**

    Se smoke fechada regressar em <48h e o agente criar bug novo em vez de reabrir o ticket original, registrar em DIARY como `[smoke-regression-misclassified]` + reabrir o ticket original + close o bug novo com link de continuidade.

    **E) Aplicação:**

    Esta rule só vale onde existe override smoke = fecha (não é default global). Default global continua rule #11 (confirmação humana escrita). Projetos com smoke = fecha aplicam esta rule.

19. **ETERNAL.md — sacred file OBRIGATÓRIO. A constituição de TODO projeto.**

    ETERNAL.md **não é opcional** — todo projeto tem um. É a constituição: regras invioláveis + **minimamente as business rules extraídas do código**.

    **A) Business rules = backup estrutural lógico (o coração desta rule).**

    ETERNAL.md guarda as regras de negócio extraídas do código — **sanitizado ou não, independente de serem versionadas/pushed**. Pensa como um backup lógico-estrutural: com as business rules documentadas aqui, dá pra **refazer o app do zero, em qualquer formato/stack**, se necessário. Por isso a extração é crítica e tem que ser feita com cuidado, sempre armazenada aqui.

    **B) Extração SEMPRE on-demand — MUITO importante.**

    Sempre que código novo introduz regra de negócio não-óbvia, **extrai pra ETERNAL.md** na hora (seção própria, Layer 2 do dual-layer rule #23). Não acumula dívida — extração é contínua, on-demand, toda vez. Inline no código vira pointer minimal pra `ETERNAL.md §X.Y`. Pattern §22 trim candidates ledger preserva debt orgânico sem PR de refactor standalone.

    **C) Conteúdo:**
    - Regras invioláveis (constituição do projeto).
    - **Business rules por domínio** (roteamento de pagamentos, cálculo de fees, fail-closed, multi-tenant, etc) — exaustivo, human-readable pt-BR (rule #9 exception). Ex.: `§17 Payment routing`, `§18–§32` Ondas do produto.
    - Projetos cross-sprint (livro, paper, MCP próprio, dataset): nome+escopo, status, próximos marcos, links (repos/DOIs/URLs), pessoas, histórico curto (2-3 marcos; log completo vive no DIARY).
    - Pode incluir rationale, alternativas consideradas, edge cases, invariantes pinned por tests, links spec/PR.

    **D) Onde mora:** root do repo ou `discipline/ETERNAL.md`. Gitignored se contém info pessoal/comercial que não vai pra remote público.

    **E) Quando update:** no fim da sessão (rule #5) **+ on-demand sempre que regra de negócio for tocada/introduzida** (§B). Sessão operacional pura (deploy/fix sem regra nova) não precisa — mas QUALQUER regra nova → extrai na mesma sessão, antes do PR.

    **F) Diferença vs DIARY:** DIARY = log cronológico de execução ("o que aconteceu"). ETERNAL = constituição + business rules + estado atual ("as regras + onde tá"). DIARY é history; **ETERNAL é a fonte pra reconstruir o app**.

20. **Skills são extensão das discipline rules, não duplicata.**

    **Origem:** 2026-05-19 — duplicação detectada entre rule #15 (comment hygiene) e skill `comment-discipline` (regra de estilo herdada do time de um projeto específico). Conteúdos tematicamente idênticos com flavors de projeto diferentes. Acumular sobreposição vira ruído + risco de divergir.

    **A) Hierarquia:**

    - **Discipline rules globais (CLAUDE.md)** — princípio + filosofia + decisão. Cobre QUE / POR QUÊ.
    - **Skills (~/.claude/skills/)** — mecânica + scripts + templates + how-to específico de stack. Cobre COMO em situação X.

    Skill cobrindo o mesmo tema que rule global → skill referencia a rule pra princípio + se foca em mecânica/scripts/automação. Skill NÃO repete o texto da rule.

    **B) Quando criar skill nova:**

    - Mecânica reutilizável de stack (Laravel/Flutter/FastAPI/etc) que ajuda agente a operar bem nesse contexto.
    - Templates + scripts + audit tools que precisam morar perto da execução.
    - Triggers contextuais (palavras-chave do humano) que merecem skill auto-invocation.

    **C) Quando NÃO criar skill nova:**

    - Princípio geral cabe melhor como rule global → adicionar lá.
    - Skill duplicaria uma existente — auditar a existente primeiro.
    - Conteúdo é puramente teórico (sem mecânica/scripts/templates) — vira rule global.

    **D) Auditoria retroativa:**

    Skills existentes que sobrepõem rules globais devem ser refatoradas pra:
    1. Manter a parte mecânica (scripts, templates, audit tools, exemplos por linguagem).
    2. Remover restatement do princípio — substituir por pointer à rule global ("Princípio: ver CLAUDE.md global rule #N").
    3. Plus: a skill mantém triggers + contexto-específico-de-stack que rule global não tem.

    **E) Penalidade auto-imposta:**

    Se criar skill nova com conteúdo que já tem rule global cobrindo, registrar em DIARY como `[skill-duplication]` + plano de refactor: extrair mecânica original da skill, pointer pra rule global, remover restatement.

21. **PR é o ÚLTIMO passo, nunca o primeiro.**

    **Origem:** 2026-05-23 — Fausto cravou a regra explicitamente após terceiro caso de race condition humana no TICKET-179:
    - PR #201 mergeado antes de Codex round-1/round-2 terminarem → PR #202 follow-up.
    - PR #208 mergeado antes de Codex round-2 verificar fold-in → branch fold-in ficou local sem PR.
    Cada vez que o agente abre PR cedo, abre janela pro tech lead ver CI verde + aprovar antes do agente terminar o ciclo de revisão. Custo: PR extra + deploy hiccup + work duplicado.

    **A) Ordem obrigatória pra qualquer branch que vai virar PR:**

    1. **Implementar completo** — código + testes novos + ajustes em testes existentes.
    2. **Suite full passing** — `php artisan test` / `flutter test` / o que valer pro stack.
    3. **Linters clean** — `pint`, `phpstan/larastan`, `flutter analyze`, `dart format`.
    **Checklist pré-PR obrigatório — TRIO (não dupla). Nesta ordem, cada passo loopa até passar:**
    4. **Gate de segurança (security-audit)** — rodar N turnos até **aprovar** (OWASP Top 10 / CWE, scan de segurança primeiro). Aplicar fixes in-branch a cada turno.
    5. **Gate de coverage adversarial** — múltiplos agentes (idealmente de modelos/empresas diferentes) escrevem testes adversariais; rodar **pacientemente até TODOS os testes passarem** (suite verde + gaps cobertos).
    6. **Gate de review adversarial** — os mesmos agentes revisam adversarialmente; **N rounds até VEREDICT = APROVAR** (consenso, zero Crítico/Alerta aberto). Aplicar fixes in-branch a cada round. *(No setup do autor os três gates são as skills `/security-audit`, `/triad-coverage`, `/triad-review`.)*
    7. **SÓ ENTÃO** `gh pr create` abre PR.

    Este trio substitui o antigo duo de gates — agora os 3 agentes (idealmente de modelos/empresas diferentes) cobrem o ponto cego um do outro. Ordem importa: segurança primeiro (audit), depois blindar com testes (coverage), depois esfregar bugs (review).

    **B) O trio roda SEM PR aberto.**

    Os três gates rodam contra `git diff origin/main...HEAD` (não exigem PR). Push da branch é OK em qualquer momento; abrir PR é o que NÃO pode acontecer antes do trio fechar verde. Fluxo:

    ```bash
    git push -u origin <branch>          # OK em qualquer momento
    # gate 1: security-audit — N turnos até aprovar
    # gate 2: coverage adversarial — até TODOS os testes passarem
    # gate 3: review adversarial — N rounds até VEREDICT APROVAR
    gh pr create --base main --head <branch> ...   # finalmente PR
    ```

    **C) Exceção hotfix urgente:**

    Se produção está ATIVAMENTE quebrada AND o fix é pequeno, urgência pode justificar abrir PR após uma única round de Codex com verdict "Aprovar com ajustes P1" — **se** os ajustes estão documentados explícitos no PR body pro merger. Mesmo nesse caso: **mínimo uma round de Codex roda antes**. Nunca PR sem Codex rodado.

    **D) Excecão hard:**

    Mudanças apenas em `discipline/` (sacred files locais, gitignored) — não viram PR. Editar direto, commit direto em qualquer branch que tu tiver. Rule #20 + #26 não aplicam.

    **E) Penalidade auto-imposta:**

    Se abrir PR antes de completar o ciclo (Codex pendente OU verdict não-aprovar OU fixes não aplicados), registrar em DIARY como `[pr-opened-too-early]` + plano de remediação:
    - Cenário (a): tech lead ainda não mergeou → adicionar comentário PR body "AGUARDANDO Codex roundN — não mergear até verdict ✅". Continuar rounds. Push commits subsequentes pra mesma branch.
    - Cenário (b): tech lead JÁ mergeou → criar branch follow-up com fixes pendentes, abrir PR novo (custo já pago, minimizar lição pra próxima).

    **F) Lição operacional:**

    Tech lead vê o PR como "estado final pra reviewer humano". Não tem como ele saber que tu pretende rodar mais 2 rounds de Codex depois — o sinal social do "PR aberto" diz "pronto pra revisar". Manter o sinal honesto: PR aberto = pronto, não "em progresso".

    **G) Migrations Laravel são append-only — fixes pós-deploy = nova migration forward-only.**

    Subponto importante quando rule #21 aplica a migrations:

    Laravel marca migrations como `applied` no `migrations` table. **Migrations applied NUNCA rodam novamente** (exceto via `migrate:rollback` explícito). Logo:

    - Se uma migration tem bug + foi applied em algum env → corrigir o file da migration aplicada **NÃO FUNCIONA** nesse env. O conteúdo novo nunca executa lá.
    - Tentar "consolidar" código de uma migration nova dentro de uma applied é fail mode: o env stuck na velha vai rodar o conteúdo novo (porque marcada NOT applied lá ainda); o env que já passou pela velha vai pular a nova consolidação.
    - Sintoma típico: round-N de Codex sugere "fold tudo numa migration só pra eliminar gap". Tentador. **Mas só funciona pra envs novos (migrate:fresh).** Envs que já deployaram a versão anterior ficam sem o fix.

    **Remédio correto**: SEMPRE nova migration forward-only que faz idempotent cleanup + add da versão correta. Esse padrão funciona em:
    - Envs novos (rodam old + new em sequência, ambas idempotent).
    - Envs stuck no failed old (retry old + new após fix).
    - Envs com old applied OK (skip old, run new que detecta state já correto e no-op).

    **Penalidade específica**: se sugerir "fold migration N+1 dentro da migration N applied", registrar em DIARY como `[migration-fold-mistake]` + reverter pra forward-only.

    **Origem**: 2026-05-23 TICKET-179 hotfix MySQL. Codex round-1 do PR #208 sugeriu separar em 2 migrations (120002 no-op + 010000 BIGINT). Round-2 sugeriu fold-in (consolidar 010000 dentro de 120002). Tentei. Codex round-3 do fold-in flagou P1 fatal: "Laravel never re-runs applied migrations — fold-in só funciona pra envs novos, envs que deployaram 120002 antes ficam sem o fix". Branch fold-in abandonada. Main com PR #208 deploy (2 migrations) ficou como estado correto.

    **H) Dual-layer documentation step (rule #23):**

    Entre o passo 3 (linters clean) e o trio (passo 4, gate de segurança) da ordem §A, encaixa o ciclo dual-layer **quando código novo introduziu regra de negócio não-óbvia** (ETERNAL.md é obrigatório — rule #19):

    3.5a. **Extract regras pra ETERNAL.md §X.Y** (subseção nova OU estende existente).
    3.5b. **Refatora inline pra short + pointer** `ETERNAL.md §X.Y` (Workflow A) OR confirma inline já minimal (Workflow B).
    3.5c. **Sanity check** — re-leitura do diff: nenhum inline verbose violator de rule #15 sobrou; ETERNAL.md subseção coerente com inline pointers.

    Razão da ordem (3.5 antes do trio): o review adversarial flaga inline verbose antes do gold migrar pra ETERNAL.md. Extract first → trio revisa código JÁ trimmed → menos rounds, menos atrito reviewer.

    Cross-ref completa em **rule #23**.

22. **Toda task UI/frontend: entry points e as coisas óbvias primeiro, polish depois.**

    **Origem:** 2026-05-25, cravado pelo Fausto — agente vinha tocando UI sem rodar audit de design system → drift entre superfícies (apps de perfis diferentes vs painel web) + ad-hoc styling + tokens hardcoded. Primeiro os entry points e o óbvio (botões, rotas, telas alcançáveis, estados vazios), depois o polish. Defense-in-depth aplica ao visual layer também. *(No setup do autor: `/button-remember` + `/web-rememberer` para entry points, `/impeccable` para polish.)*

    **A) Trigger automático (qualquer dessas condições aciona invocação):**

    - Task menciona Flutter widget / screen / page / dialog / sheet / bottom-sheet.
    - Task menciona Blade view / panel page / form / modal.
    - Task menciona web marketing / landing page / dashboard.
    - Task menciona "polish", "redesign", "audit visual", "ajeitar a UI", "alinhar layout", "design".
    - Task envolve tokens de cor, tipografia, espaçamento, motion, ícones.
    - PR pre-merge com mudança em `frontend/lib/` ou `backend/resources/views/`.

    Se ANY dessas trigger, **invoque `/impeccable` antes de tocar qualquer código de UI**. Não é opcional. Mesmo que seja só `/impeccable audit <target>` no final pra validar antes do PR.

    **B) Workflow obrigatório — entry points ANTES do polish:**

    0. **`/button-remember` + `/web-rememberer` (rapidinho, PRIMEIRO):** garantem que toda tela/feature nova tem botão/menu de acesso — app (gestor+motoboy) E web Blade. São skills de *wiring* (plugam o entry point esquecido pra QA/humano/user alcançar a feature sem digitar URL nem debugger). SÓ DEPOIS o `/impeccable` embeleza. Wiring primeiro, beleza depois.
    1. **Primeira vez no projeto:** `/impeccable teach` → `PRODUCT.md` + `/impeccable document` → `DESIGN.md`. Setup one-time per surface.
    2. **Nova tela:** `/impeccable craft <feature>` → diff shape-then-build → review → aplicar.
    3. **Tela existente que precisa ajuste:** `/impeccable polish <target>` → targeted diff → review.
    4. **Pre-merge UI PR:** `/impeccable audit <target>` → a11y + responsive + anti-pattern check → aplicar fixes → SÓ ENTÃO o trio pré-PR (rule #21: `/security-audit` → `/triad-coverage` → `/triad-review`).
    5. **Refactor visual / brand drift:** `/impeccable redo <section>` ou `/impeccable critique <target>`.

    **C) Output discipline:**

    - Impeccable produz **diffs** — sempre revisar antes de aplicar (não auto-accept).
    - Diffs respeitam rule #15 / ETERNAL §3 comment hygiene — sem narrativa em style adjustments.
    - Cores preferem **tokens** (`AppColors.brandPrimary`) sobre hex literais. Se Impeccable sugerir token que não existe, **adicionar o token primeiro em commit atômico separado**, depois aplicar polish — nunca inline magic hex.
    - Apenas a paleta brand do projeto (registrada no ETERNAL, ex. §6 "brand palette": primary + secondary com hex pinados) deve permear deliverables.

    **D) Quando NÃO precisa rodar:**

    - PR backend-only, zero arquivo UI tocado.
    - Refactor de código com zero delta visual.
    - Bug fix de lógica (não-UI) que não muda render.

    **E) Manual completo:** ETERNAL §16 tem CLI commands, setup, PRODUCT.md / DESIGN.md, integration com `button-remember` / `web-rememberer` / `flutter-cfo`. Tutorial autor: https://impeccable.style/tutorials/getting-started/

    **F) Penalidade auto-imposta:**

    Se mergear UI PR sem ter rodado `/impeccable audit <target>` pelo menos uma vez, registrar em DIARY como `[impeccable-skipped]` + remediation:
    - Rodar audit retroativo no merged code.
    - Aplicar fixes em PR follow-up.
    - Não repetir.

    **G) Aplicação retroativa:**

    Esta rule entra em vigor a partir de 2026-05-25. Surfaces existentes (dashboard motoboy/gestor, panel Blade) ficam como histórico — não force audit em massa. Quando próxima task UI tocar uma surface, audit + polish orgânico naquela.

23. **Dual-layer documentation — inline minimal + ETERNAL.md extenso (padrão obrigatório).**

    **Origem:** 2026-05-26 — sessão extração massiva ETERNAL.md §17-§32 sob review feedback de um colega no PR #218 ("comments maiores que a implementação"). Pattern validado: inline minimal + gold migrado pra ETERNAL.md cross-sprint. Fausto cravamento: pattern vira **default obrigatório**, não case-by-case.

    **A) O padrão:**

    Toda mudança de código que introduz **regra de negócio não-óbvia** segue ciclo dual-layer:

    **LAYER 1 — Inline minimal (no código):**
    - Comentário curto (1-3 linhas máximo).
    - Aponta pra ETERNAL.md seção específica quando contexto não-óbvio merece preservação.
    - Format típico: `// <substância técnica curta> — ver ETERNAL.md §X.Y` OU `// <gold curto autocontido sem pointer>`.
    - Zero narrativa TICKET, zero historinha, zero "Antes/Now", zero `(Codex Pn-X)` prefix.

    **LAYER 2 — ETERNAL.md extensive (sacred file cross-sprint):**
    - Seção própria com contexto exaustivo. Sem economia de espaço (300+ linhas pra função pequena tá liberado).
    - Pode incluir: rationale histórico, decisões alternativas consideradas, exemplos de uso, edge cases, invariantes pinned por tests, links pra spec/PR.
    - Cross-references entre seções OK e incentivado.
    - Tom human-readable pt-BR (rule #9 exception — ETERNAL é human-readable).

    **B) Dois workflows válidos:**

    **Workflow A — "comentário normal + cleanup depois"** (recomendado se memory bandwidth limitada durante implementação):
    1. Escreve código + comentários **normais/verbose** (OK enquanto implementa).
    2. Termina toda a implementação + tests + lints + suite passing.
    3. **Extrai regras pra ETERNAL.md** (subseção nova OU estende existente).
    4. **Refatora inline pra short + pointer** ETERNAL.md §X.Y.
    5. Roda PR-is-last sequence (rule #21: trio `/security-audit` → `/triad-coverage` → `/triad-review`) — só ENTÃO abre PR.

    **Workflow B — "comentário curto + memory note"** (se memory bandwidth boa durante implementação):
    1. Escreve código + comentários **já curtos** desde o início (inline minimal first try).
    2. Mantém **mental note / TODO list** do que precisa comentar extenso em ETERNAL.md.
    3. Termina toda a implementação + tests + lints.
    4. **Extrai regras pra ETERNAL.md** (batch único no fim, sweep da memory note).
    5. Verifica inline coerente com ETERNAL.md content (pointer aponta pra subseção certa).
    6. PR-is-last sequence → abre PR.

    **C) Timing crítico — ANTES de abrir PR:**

    Toda essa cadeia (ETERNAL extract + inline trim) acontece **ANTES de `gh pr create`**. NÃO vira:
    - Follow-up PR de refactor comments (Fausto vetou explícito).
    - Trabalho pós-merge (perde context / reviewer já viu inline verbose).
    - "Vou documentar depois" (vira nunca).
    - Commit follow-up pós-CHANGES_REQUESTED (custo extra do reviewer apontando).

    Cross-ref rule #21 (PR é último passo) — extract+trim entram entre "fix in-branch" e "abrir PR" no pipeline.

    **D) Quando NÃO precisa extract pra ETERNAL.md:**

    - Bug fix de typo (1-line change, sem regra de negócio nova).
    - Refactor mecânico (rename variável, format) sem mudança semântica.
    - Mudança em código já documentado em ETERNAL.md (só update inline pointer + opcional estender seção existente se mudou algo material).
    - Hotfix urgente (rule #21 §B já permite skip — extract orgânico depois quando estável).
    - Mudança em arquivo de teste (tests são autodocumentantes via método naming + assertion shape).

    **E) Quando NÃO precisa trim inline:**

    Comentário existente fica intacto se:
    - JÁ é gold atemporal técnico (sem TICKET/historinha/Codex prefix).
    - Cobre regra contábil/fiscal não-óbvia que merece estar perto do código.
    - É tipo/return docblock estrutural (`@param`, `@return`, `@throws`).
    - É warning crítico tipo `// DO NOT` / `// RACE CONDITION` / `// SECURITY` que precisa ser visto inline scanning fast.

    **F) Quando o agente NÃO tem ETERNAL.md no projeto:**

    ETERNAL.md é obrigatório (rule #19). Se faltar num projeto legado, criar imediatamente; enquanto não existe:
    - Default vira "inline normal" — Layer 1 não-trim aggressively (mas ainda atemporal por rule #15).
    - Pode propor criar ETERNAL.md ao humano se trabalho recorrente cross-sprint surgir.
    - Não tentar usar SPRINT.md OR DIARY.md como ETERNAL substitute (sprint files são curtos + cronológicos; ETERNAL é cross-sprint + por-domínio).

    **G) Pattern §22 trim candidates ledger (extract-only mode, não escrita de código nova):**

    Quando varrendo código existente pra extrair pra ETERNAL.md **sem escrever código novo** (ex.: Ondas 1-3 desta sessão), os comments antigos violadores **NÃO são fixados imediatamente**:
    - Vão pra ledger `§22 Comment trim candidates` no ETERNAL.md.
    - Trim orgânico em PRs futuros que tocarem aqueles files.
    - **NÃO criar PR de refactor de comentário standalone** — Fausto vetou. PR de refactor de comments puro vira ruído sem feature attached.

    **H) Penalidade auto-imposta:**

    Se abrir PR sem rodar extract pra ETERNAL.md quando código novo introduziu regra de negócio não-óbvia:
    - Registrar em DIARY como `[eternal-extract-skipped]`.
    - Plano remediação: extract no mesmo PR (commit follow-up antes merge SE PR ainda OPEN) OR fixed in next-PR explicit reference.
    - Próximo bloco de trabalho **rodar extract primeiro** antes de qualquer outra coisa pra recuperar disciplina.

    Se mergear PR com comments verbose violando rule #15 SEM ter extract pra ETERNAL.md:
    - Registrar em DIARY como `[dual-layer-skipped]`.
    - File names tocados → §22 trim candidates pra remediação orgânica futura.

    **I) Cross-ref outras rules:**

    - **Rule #18** comment hygiene — Layer 1 enforcement (inline minimal + atemporal). Esta rule expande pra dual-layer obrigatório.
    - **Rule #24** ETERNAL.md sacred file — Layer 2 location. Esta rule confirma ETERNAL.md como Layer 2 canonical.
    - **Rule #26** PR é último passo — timing constraint absoluto. Extract+trim entra entre "fix in-branch" e "abrir PR".
    - **Rule #26** trio pré-PR — `/security-audit` → `/triad-coverage` → `/triad-review` rodam ANTES do dual-layer extract (o review flag inline verbose, fix in-branch já cobre).
    - **Memory `feedback_comment_discipline_spirit`** — gold preservado, narrativa proibida. Esta rule reinforce: gold migra pra ETERNAL, narrativa some.
    - **Memory `feedback_local_only_classified`** — ETERNAL.md gitignored OK; inline pointer no PR é o sinal externo visible.

    **J) Padrão de inline pointer:**

    Formatos canonical aceitos pra inline pointer:
    ```php
    // Anti-dupla-contagem CMV/embalagem — ver ETERNAL.md §17.9.
    // Categorias contábeis — ver ETERNAL.md §17.2 para tabela de roteamento.
    /**
     * Sincroniza ExpenseEntry classificados em buckets do checklist.
     * Regras de roteamento, anchor fallback e invariante Σ: ver ETERNAL.md §17.5 a §17.10.
     */
    ```

    Plus inline GOLD curto autocontido (sem pointer) também OK quando o ponto cabe em 1 linha:
    ```php
    // Lock antes da idempotence check pra evitar TOCTOU window.
    // Ordering required: phone before CPF (11 digits são ambíguos).
    // round-half-up bate com decimal(:,2) do schema fee_value.
    ```

    **K) Aplicação retroativa:**

    Esta rule entra em vigor a partir de 2026-05-26. PRs já mergeados ficam como histórico — não force refactor retroativo em massa. PRs em flight (ex.: PR #218 TICKET-179) já aplicaram o pattern via Workflow A ad-hoc — válido. Próximo PR após esta rule aplica Workflow A OR B formal.

24. **No Co-Author trailer em commits + no `🤖 Generated` em PR bodies — token economy.**

    **Origem:** 2026-05-27 Fausto — "pare de se co autorar redundantemente em cada commit, é muito output token que da pra economizar" + "Dropa [🤖 Generated do PR body], é redundante, ja tem claude.md no repo".

    **A) Escopo (cross-project, global):**

    1. **Commit trailer** `Co-Authored-By: Claude Opus 4.7 <noreply@anthropic.com>` — **OMITIR** em todo commit.
    2. **PR body footer** linha `🤖 Generated with [Claude Code](https://claude.com/claude-code)` — **OMITIR** em todo PR.

    **B) Why:**

    - **Token waste:** trailer + footer custam output tokens em CADA commit/PR. Acumulam em sessões longas (10+ commits + N PRs). Não-trivial.
    - **Redundância:** origem já clara via `CLAUDE.md` no repo + branch naming (`claude/*`) + tooling metadata (GitHub action author = Claude).
    - **Ruído visual:** commit log + PR body mais limpos.

    **C) How to apply:**

    - `git commit` / `git commit --amend`: subject conventional + body se necessário + nada mais. Sem trailer.
    - `gh pr create --body` / `gh pr edit --body`: corpo termina na última seção técnica. Sem footer 🤖.
    - Override explícito de qualquer default sugerido pelo harness Claude Code ("End commit messages with..." / "End PR bodies with..."). Esta rule global wins.

    **D) Retroativo:**

    Forward-only. Commits/PRs anteriores ficam como histórico — `git rebase -i` + force-push pra remover trailer custaria mais token que o trailer original. Net loss.

    **E) Exceção:**

    Co-authoring REAL (humano + agente colaboraram via pair em mesmo commit, OU Codex contribuiu mid-PR) — registrar via mensagem do PR body / commit body texto normal, NÃO via `Co-Authored-By` trailer mecânico. Trailer é convenção GitHub que infla avatars sidebar — não vale o token cost pra single-agent commits.

25. **Sempre `gh pr merge --merge` — nunca `--squash` nem `--rebase`.**

    **Origem:** 2026-05-28 Fausto — "nao usa mais squash blz? usa so o outro que preserva".

    **A) Comando canonical:**

    ```bash
    gh pr merge <N> --auto --merge --delete-branch
    ```

    `--auto` — merge dispara quando CI verde (ou imediato se CI já clean).
    `--merge` — cria merge commit, preserva todos commits atomic da branch como-is em master.
    `--delete-branch` — limpa branch remoto pós-merge.

    **B) Why `--merge`:**

    - **Preserva atomic commits** — SPRINT §0 rule típica "Atomic commits per logical change. One commit per change" só faz sentido se master preserva os commits. Squash colapsa N → 1, mata granularidade.
    - **Mensagens individuais visíveis** em `git log` — cada commit explica seu próprio scope (rationale, tests, edge cases). Squash junta tudo no PR body, perde estrutura.
    - **Bisect granular** — `git bisect` pode landar em commit pré-fix vs pós-fix dentro de PR longo. Squash perde resolução.
    - **Co-authoring real preservado** — se Codex/humano contribuíram commits específicos, autoria fica intacta.

    **C) Why não `--rebase`:**

    Rebase linearizar é tentador mas:
    - Quebra topology branching visual em `git log --graph`.
    - Re-escreve SHAs dos commits da branch (perde rastreabilidade pra discussion de PR comment).
    - Mistura commits do PR com commits de master sem demarcação clara.

    Merge commit explícito é o sinal "este bloco de N commits veio do PR #X" — preservar isso é o ponto.

    **D) Tradeoffs aceitos:**

    1. **History noise:** master ganha merge commit por PR. Mitigação: `git log --oneline --first-parent` mostra só PR-level events.
    2. **Revert PR:** `git revert -m 1 <merge_sha>` (não `git revert <sha>`). Pouco mais ceremonioso mas é raro.
    3. **Cherry-pick PR inteiro:** `cherry-pick -m 1 <merge_sha>` ou cherry-pick N commits da branch. Aceitável.
    4. **Bisect tooling:** pode landar dentro de WIP commit não-funcional. Workaround: `git bisect --first-parent` (Git 2.29+).
    5. **Disk size:** ZERO impacto — git store diffs eficiente independente do strategy.

    **E) Edge case PR single-commit:**

    PR de 1 commit ainda usa `--merge` (gera merge commit + 1 branch commit em master). Custo: +1 commit noise. Aceito — consistência > otimização micro.

    **F) Override:**

    Esta rule global wins sobre quaisquer prompts do `gh` CLI que sugiram squash/rebase como default. Sempre `--merge` explícito.

26. **Mechanical-gate-over-self-discipline — erro logado ≥2× DEVE virar trava mecânica, não 3ª regra-prosa.**

    **Origem:** digest DIARY 2026-05-30 (216 entries). As famílias de erro recorrente (`[pre-merge-skip]`, `[pr-opened-too-early]`, `[migration-fold-mistake]`, `[ticket-inflation]`, `[overwrite-without-asking]`, `[prod-trespass]`, CI-red-ignorado) reduzem a UMA forma-mãe: *um gate existia em princípio (uma regra, uma intenção) e foi pulado sob pressão.* Self-discipline falha sob compaction pressure — a própria rule #12 já admite isso pro plan-mode. A cura nunca é "me esforço mais"; é mover o check da disciplina do agente pra dentro da toolchain.

    **A) Regra:** quando o mesmo mistake-class aparece **2+ vezes** no DIARY, uma regra-prosa já falhou 2×. Proibido escrever a 3ª regra-prosa pro mesmo erro. Em vez disso, construir o **gate mecânico** — na rung mais alta viável da ladder (§F). Skill `postmortem-to-gate` faz o mapa mistake-class → gate.

    **B) Gatilho:** ao logar qualquer `[label]` de penalidade no DIARY, rodar `postmortem-to-gate` na mesma sessão. Se já existe ≥1 ocorrência prévia do mesmo label → o gate vira **obrigatório**, não opcional. Decide-and-flag (#7§D) basta pra erro inédito; reincidência (≥2×) exige trava mecânica.

    **C) Auditoria periódica:** o digest (`diary-digest`) audita todo label com count ≥2 sem gate materializado = dívida a fechar. Saída do digest inclui a tabela família → frequência → gate → status.

    **D) Exceção — fuzzy demais pra lint/hook:** mistake-class que não dá pra capturar mecanicamente (ex.: "spec ambíguo resolvido sozinho", "decisão de design fora do spec") cai pra checklist `regression-guard` (rung mais fraca, mas ainda mecânica/pre-flight) + Q-postmaiden no HUMAN.md. Nunca "vou lembrar".

    **E) Não-confia-em-prosa, incluindo esta:** esta própria rule é prosa. O que a torna mecânica são as 3 skills que a materializam (`diary-digest`, `regression-guard`, `postmortem-to-gate`) + o agent `diary-miner`. A rule é o princípio; as skills são a trava. Cross-ref #25 (skills são extensão das rules) + #14 (defense-in-depth nativo+estrutural).

    **F) Ladder de força do gate (preferir sempre a rung mais alta viável):**
    1. **PreToolUse hook** — recusa mecânica da ação (bloqueia `gh pr create` até trio verde; bloqueia edit em migration já aplicada). Mais forte. Mora em `~/.claude/settings.json` hooks ou git hook do repo. Neste projeto, gates de bloqueio de PR ficam FORA do lefthook por escolha — o reviewer humano não deve ver gate interno do agente; preferir PreToolUse hook Claude-side ou pre-flight de skill.
    2. **CI check** — falha o build (pós-push). `php -l` em arquivos mudados, `pint --test`, gitleaks allowlist, teste adversarial de constraint.
    3. **Contract / regression test** — pina o invariante na suite. login-payload == /me-payload; partial-unique overlap; job rodando de verdade (sem `Bus::fake()`).
    4. **Lint / static rule** — flag do pattern. Ban `whereDate` em coluna UTC tz-naive; flag `{{ }}` ao redor de `base64,`; flag `env('X', default)` em var empty-prone.
    5. **Skill pre-flight checklist** (`regression-guard`) — rung mais fraca, fallback pra classes fuzzy. Catch antes da ação, não postmortem depois.

27. **TDD+SDD Duplo — método-padrão pra feature/subtask nova (origem: 2026-06-05, cravado pelo Fausto).**

    A ideia central: **externalizar o objetivo em dois artefatos duráveis ANTES de programar** — um SPEC (Spec-Driven) e uma bateria de testes TDD vermelhos. Implementar vira "fazer os testes ficarem verdes seguindo o spec" — objetivo claro e resiliente a compaction (os arquivos sobrevivem; a conversa não).

    **Ordem obrigatória:**
    1. **SDD — escrever o SPEC primeiro.** `specs/SPEC_<FEATURE>_TICKET<XX>.md` (specs/ gitignored/local-only). Lido do **ticket VIVO** (o tracker vivo vence spec/plano antigo; conferir as-built e supersedir o que driftou). Coração = seção **"Testable Contract"**: nomes de rota, mapas enum→label, semântica de mutação/status, cenários de aceite, isolamento multi-tenant — **separada** do que é só visual/UX (validação humana/smoke; não se faz TDD de pixel). O contrato preciso é o que faz os 3 agentes escreverem testes IDÊNTICOS, sem inventar APIs divergentes.
    2. **TDD — o trio escreve os testes ANTES do código.** três agentes — idealmente de modelos/empresas diferentes — todos no tier máximo de capability (cobrem o ponto cego um do outro na AUTORIA, não só no review). Cada um no seu `_triad/{agente}/`; **eu supervisiono, arbitro contradições de contrato, fundo e dedup** numa suíte coerente. Dispatch pela mecânica da sua skill de coverage adversarial (no setup do autor, `triad-coverage`). Testes ficam **VERMELHOS pelo motivo certo** (rota inexistente / 404 / classe ausente — NUNCA assert mal-escrito). Tag/grupo `tdd` **excluído do run default** (equivalente do seu framework de testes; ex.: `--exclude-group tdd` no hook + CI) pro vermelho coexistir com hook/CI verde. Commitar os vermelhos = durável.
    3. **Implementar até verde**, removendo a tag `tdd` de cada teste graduado (vermelho→verde).
    4. **Gates rule #21** (trio review até APROVAR) → PR.

    **Por que dual:** o SPEC torna o TDD de UI tratável (fixa o contrato testável — rotas/labels/isolamento/persistência — e isola o visual não-testável). Sem spec os agentes divergem; sem testes o spec é só prosa. Juntos: contrato → testes que o enforçam → implementação que os satisfaz.

    Mecânica = skill de método (no setup do autor, `tdd-sdd`; referencia a skill de coverage pro dispatch + rule #21 pros gates; não duplica — rule #20). O `@group tdd` excluído é trava de hook (rule #26 ladder), não auto-disciplina.

28. **Loop padrão para task/alvo adquirido.**

    1. **Recon** — ler a fonte da verdade que o humano providenciou: o ticket, o SPEC, a issue, o doc. **Se não existir, solicitar urgentemente antes de qualquer código** — recon sem fonte é chute.
    2. **Método padrão** — a partir do Recon, gerar o **SPEC+TDD** dele (rule #27): spec primeiro, testes vermelhos antes do código.
    3. **Implementação** — em pequenos incrementos, cada um testado **adversarialmente**, de preferência por agente de outro modelo/outra empresa (ou mais de um). Incremento só avança com testes adversariais verdes **+ aprovação**. Em caso de paralelismo, usar **dynamic workflows** para paralelizar os incrementos — e também os testes adversariais, na ausência de um agente da concorrência.
    4. **Caça a bugs** — bateria adversarial final com os agentes concorrentes disponíveis, ou com dynamic workflows fazendo esse papel.
    5. **Gate humano** — aguardar revisão humana; **abrir PR apenas com permissão explícita** (rule #21).

29. **DIGEST de fim de sprint — o DIARY vira skills antes do próximo sprint nascer.**

    Quando SPRINT.md delimitar o encerramento (DoD atingido ou anotação de fim — **anotar é dever do agente**; sinais de sprint concluído sem anotação → notificar o humano antes de seguir), executar o ritual nesta ordem:

    1. **Colher** — digest do DIARY **completo** do sprint (mecânica: skill `diary-digest` no setup do autor — fan-out de miners, histograma de penalidades `[label]`, reflexão k0–k4, watermark pra não re-minerar). Extrair o máximo: falha recorrente (label ≥2×) → **skill de prevenção / trava mecânica** (rule #26 — nunca só prosa); padrão repetido → **skill utilitária**; decisão/regra de negócio durável → **ETERNAL**; atrito recorrente com o humano → **HUMAN/processo**; ouro avulso → **Mycorrhiza** (rule #16). Prova de conceito: a skill `security-audit` nasceu de um digest.
    2. **Arquivar** — renomear `DIARY.md` → `DIARY_N.md` (N sequencial, imutável dali em diante) e criar `DIARY.md` limpo com o header do sprint seguinte.
    3. **Gate de abertura** — nenhum sprint novo começa sobre DIARY não-digerido: skills e travas propostas são criadas (ou encaminhadas via HUMAN para aprovação) **antes** do próximo sprint abrir. Cada erro do diário é pago **uma vez**.

    Liturgia completa e categorias de extração: **ETERNAL §0**.

If the user mentions DIARY, SPRINT, JIRA, HUMAN, PLAN, "discipline", or asks for a sprint report / DoD generation, prioritize loading the `discipline` skill. If the user mentions UI, frontend, Flutter screen, Blade view, polish, audit visual, design, or touches the project's frontend directories, prioritize loading your polish skill (rule #22 / ETERNAL). If the user touches code that introduces business logic (new domain action / service / migration with side effects), and ETERNAL.md exists in the project, apply the dual-layer pattern (rule #23): inline minimal + ETERNAL.md extensive, both before opening PR.

---

End of discipline block. Continue with the rest of your global instructions below.
