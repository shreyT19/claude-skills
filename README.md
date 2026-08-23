# Personal curated skills

Global skills, git-tracked. Loaded by Claude Code from `~/.claude/skills/` in every session.

## Files

- `SKILL_ALIASES.md` — cheat sheet: custom short name → skill name → when to use
- `UPSTREAM.md` — machine-readable source map: `<skill> → <repo> : <path>` (used by sync script)
- `scripts/sync-upstream.sh` — re-fetch upstream, diff each tracked skill, list changes
- `.gitignore` — node_modules, .DS_Store, etc.
- `<skill-name>/` — one dir per skill, each has `SKILL.md` at minimum

## Sources

- **mattpocock** → https://github.com/mattpocock/skills (path: `skills/<category>/<name>/`)
- **pstack** → https://github.com/cursor/plugins (path: `pstack/skills/<name>/`)
- **local** → 4 pre-existing skills already here (agent-browser, find-skills, lavish, react-aria) — not tracked in `UPSTREAM.md`

## Talking to your agent

Four verbs. Skill name = the short custom name from `SKILL_ALIASES.md` OR the real name.

| Prompt to agent | Agent action |
|---|---|
| `add skill <name>` | Look up source in `UPSTREAM.md` (or ask if new). Copy skill dir. Update aliases + upstream. Commit. |
| `add skill from <repo-url>` | Clone temp. Show available skills. You pick. Copy. Register in `UPSTREAM.md`. Commit. |
| `remove skill <name>` | `rm -rf` dir. Strip from aliases + upstream. Commit. |
| `update skill <name>` | Re-fetch upstream. Diff. Show. You approve. Commit. |
| `update all skills` | Re-fetch all upstreams. Diff each. Batched review. Commit approved. |
| `list my skills` | `cat SKILL_ALIASES.md` |
| `sync to new machine` | On new box: `git clone <this-repo-url> ~/.claude/skills` |

## Rule for dir names

Dir name MUST match the `name:` field inside `SKILL.md`. Otherwise Claude Code won't load the skill. Do NOT rename dirs for readability — use `SKILL_ALIASES.md` for that.

## Rule for updates

Skills copied from upstream are frozen at copy time. `update` command diffs current dir vs upstream and lets you take, skip, or partial-apply changes. Never blind-overwrite.

## Disabled plugins

`mattpocock-skills@claude-plugins-official` is disabled in `~/.claude/settings.json` (`enabledPlugins`) so bulk skills stop loading. Only the ones cherry-picked into this dir load.

To re-enable temporarily: flip to `true` in settings — but expect skill listing to double up (bundled + local copies).
