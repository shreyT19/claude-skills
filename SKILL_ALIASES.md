# Skill aliases — personal cheat sheet

Short custom name → actual skill name → when to reach for it.

When you say "use `<custom-name>`" to your agent, agent maps → actual skill name → invokes.

## Daily (7)

| Custom name | Actual skill | When to use |
|---|---|---|
| `pr-brief` | pr-brief | Understand incoming PR before reviewing: what + why + downstream |
| `quick-review` | quick-review | 30-sec plain-English diff sanity check |
| `medium-review` | medium-review | ~2-min review: blast-radius + interrogate + judgment |
| `advanced-review` | code-review | Full 2-axis review (Standards + Spec, parallel sub-agents) |
| `debug` | diagnosing-bugs | Bug reported, test failing, weird behavior |
| `unconflict` | resolving-merge-conflicts | Git merge/rebase mid-conflict |
| `tdd` | tdd | Adding feature/fix — write test before code |
| `why` | why | "Why does X exist", "why picked Y" — design rationale dig |
| `blast-radius` | blast-radius | Before change: what else does this touch/break |
| `verify` | principle-prove-it-works | About to say "done" — run checks first |

## Frequent (10)

| Custom name | Actual skill | When to use |
|---|---|---|
| `module` | codebase-design | Designing/refactoring module interface |
| `domain` | domain-modeling | Naming things, defining domain terms |
| `prototype` | prototype | Unsure how — throwaway experiment to answer |
| `research` | research | Investigate topic, gather docs/API facts |
| `grilling` | grilling | Stress-test plan/decision before commit |
| `interrogate` | interrogate | Reading unfamiliar code to understand it |
| `architect` | architect | Subsystem-level design decision |
| `postmortem` | reflect | After task done — capture lessons |
| `yagni` | principle-laziness-protocol | About to add feature not asked for — stop |
| `shrink` | principle-subtract-before-you-add | Adding code — check if existing can be cut instead |

## Situational (16)

| Custom name | Actual skill | When to use |
|---|---|---|
| `setup-wizard` | wizard | Human-only infra/creds/dashboard steps |
| `write-agents-md` | writing-for-agents | Editing CLAUDE.md, AGENTS.md, or a skill |
| `git-safe` | git-guardrails-claude-code | Set up hooks to block dangerous git ops |
| `wait-what` | wait-what | Last message didn't land — retry simpler |
| `implement` | implement | Implement from spec/ticket end-to-end |
| `handoff` | handoff | Session ending — next agent must continue |
| `teach` | teach | "Teach me this subsystem/code" plainly |
| `unslop` | unslop | Writing prose (RFC/doc) — kill AI voice |
| `tech-doc` | technical-writing | Writing RFC / README / PR description |
| `root-cause` | principle-fix-root-causes | Quick fix would hide real bug |
| `brief-reading-user` | principle-minimize-reader-load | Writing PR reply/comment — cut noise |
| `idempotent` | principle-make-operations-idempotent | Writing backend job / handler / migration |
| `migrate-then-delete` | principle-migrate-callers-then-delete-legacy-apis | Refactoring API — no orphans |
| `types-first` | principle-type-system-discipline | FE TS work — use types to enforce invariants |
| `how-works` | how | "What does this code do at runtime" |
| `figure-it-out` | figure-it-out | Stuck, don't know how to proceed |

## Talking to your agent

- **Invoke**: "use `<custom-name>`" or "use `<actual-name>`" — agent handles either
- **Add**: `add skill <name>` or `add skill from <repo-url>`
- **Remove**: `remove skill <name>`
- **Update**: `update skill <name>` or `update all skills`
- **List**: `list my skills` (agent runs `cat SKILL_ALIASES.md`)

See `README.md` for full workflow.
