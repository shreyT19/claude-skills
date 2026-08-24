# claude-skills

> A personal, curated stash of [Claude Code](https://docs.claude.com/en/docs/claude-code/overview) skills. Handpicked, alias-friendly, and militantly opposed to installing stuff you'll never use.

<p align="center">
  <img src="./assets/cat.gif" alt="a very serious cat, silently judging your PR" width="400" />
  <br />
  <sub><i>the maintainer, seen here contemplating whether your PR follows conventional commits</i></sub>
</p>

<p align="center">
  <img alt="skills" src="https://img.shields.io/badge/skills-37-blueviolet?style=flat-square" />
  <img alt="upstream" src="https://img.shields.io/badge/upstream-mattpocock%20%2B%20pstack-blue?style=flat-square" />
  <img alt="custom" src="https://img.shields.io/badge/custom-4-orange?style=flat-square" />
  <img alt="style" src="https://img.shields.io/badge/style-caveman--optional-critical?style=flat-square" />
  <img alt="ai-attribution" src="https://img.shields.io/badge/AI--attribution-blocked-black?style=flat-square" />
</p>

Because installing an entire skills marketplace to use three of them is like buying an IKEA store to get one screwdriver.

---

## What is this

A single git repo that lives at `~/.claude/skills/`. Every subdirectory is one skill. Claude Code loads all of them globally in every session, on every project, without asking permission.

Instead of installing whole plugin bundles (mattpocock, pstack, superpowers, ...) and taking the entire lot, this repo cherry-picks the skills that earn their keep and quietly ignores the rest.

Think of it as a curated Spotify playlist, except the songs are AI capabilities and the algorithm is "did I actually use this in the last month".

## Why bother

- **You control the roster.** No mystery skills. No plugin-update surprises. If it's here, you approved it.
- **Sync across machines.** Clone the repo. Done. Your entire skill setup, portable.
- **Aliases you can remember.** Skills come with awful names. `principle-minimize-reader-load` becomes `brief-reading-user`. Or whatever you want.
- **Multi-source.** Skills from different upstreams, all in one folder, all governed by one alias table.
- **Small.** Currently ~600 KB. No `node_modules`. No transitive dependencies. Just markdown.

## Quick start

```bash
git clone git@github.com:shreyT19/claude-skills.git ~/.claude/skills
```

That's it. Restart your Claude Code session. Skills auto-load.

To disable a bundled plugin whose skills you cherry-picked (recommended, avoids duplicates):

```jsonc
// ~/.claude/settings.json
"enabledPlugins": {
  "mattpocock-skills@claude-plugins-official": false
}
```

## What lives here

| Category | Count | Where from |
|---|---|---|
| Engineering + productivity | 15 | [mattpocock/skills](https://github.com/mattpocock/skills) |
| Design principles + tools | 18 | [cursor/plugins pstack](https://github.com/cursor/plugins/tree/main/pstack) |
| Custom review workflow | 4 | Written locally (see `pr-brief`, `quick-review`, `medium-review`, orchestrator + judgment layer) |

Plus:

- **`SKILL_ALIASES.md`** — the cheat sheet. Short alias → real skill name → when to reach for it.
- **`UPSTREAM.md`** — source-of-truth map from each skill to its upstream repo + path (used by the sync script).
- **`scripts/sync-upstream.sh`** — diff local skills vs upstream, selectively apply updates.

## The 4-tier review workflow

Custom skills, chained for reviewing PRs at the depth the situation actually needs.

```
PR arrives → pr-brief          understand: what + why + downstream
              ↓
           quick-review        30-sec sanity glance
           medium-review       ~2-min proper review (blast-radius + interrogate + judgment)
           advanced-review     ~5 min two-axis review with parallel sub-agents
              ↓
           post the review comment
```

<p align="center">
  <img src="./assets/alias-demo.gif" alt="alias demo" width="600" />
</p>

## Managing your skills

Talk to your agent in plain English. The verbs are baked into `~/.claude/CLAUDE.md`, so any Claude Code session understands them out of the box.

| Say to your agent | Agent does |
|---|---|
| `list my skills` | Print the alias cheat sheet |
| `add skill <name>` | Look up upstream, copy dir, register alias, commit |
| `add skill from <repo-url>` | Clone temp, let you pick which skills, register them |
| `remove skill <name>` | `rm -rf`, strip alias + upstream, commit |
| `update skill <name>` | Re-fetch upstream, diff, you approve, commit |
| `update all skills` | Same but everything |
| `sync to new machine` | Just `git clone` on the new box |

Or run the sync script directly:

```bash
./scripts/sync-upstream.sh              # diff every tracked skill vs upstream
./scripts/sync-upstream.sh figure-it-out # diff one skill
./scripts/sync-upstream.sh --apply       # interactively overwrite drifted ones
```

<p align="center">
  <img src="./assets/sync-demo.gif" alt="sync demo" width="600" />
</p>

## Contributing

Yes, PRs welcome. This started as a personal library, but if a skill genuinely earns its keep and doesn't overlap with anything already here, drop a PR.

Ground rules (short version):

- Dir name **must** match the `name:` field in `SKILL.md`. Claude Code silently ignores mismatched dirs, so a rename kills the skill.
- New skill → one row in `SKILL_ALIASES.md` + one row in `UPSTREAM.md` (or the "Local custom" section if you wrote it).
- Conventional commits. Draft PRs by default.
- No AI attribution anywhere.
- If your skill duplicates an existing one, prove why it's better before opening the PR.

Full flow, style rules, and formatting requirements: [**CONTRIBUTING.md**](./CONTRIBUTING.md).

## FAQ

**Q: Why not just install the plugins?**
A plugin is all-or-nothing. This lets me take the 15 mattpocock skills I actually use and leave the other 20 politely on the shelf.

**Q: Isn't this a fork?**
It's a curated multi-source cherry-pick with alias-based invocation. Different vibe.

**Q: What if upstream updates?**
`./scripts/sync-upstream.sh` diffs local vs upstream and lets you take, skip, or partial-apply. Never blind-overwrites.

**Q: Why are so many skills prefixed `principle-`?**
That's pstack's convention. The dir name has to equal the `name:` field inside `SKILL.md` or Claude Code silently skips it. So `principle-fix-root-causes` stays `principle-fix-root-causes`. Use the alias to give it a friendlier name.

**Q: Can I use this without the alias file?**
Yes. The alias file is a cheat sheet for humans. Claude Code invokes skills by their real name; aliases just save your memory.

**Q: What about the built-in `/code-review` slash command?**
Different thing. That's a Claude Code built-in with `low`/`medium`/`high`/`ultra` levels. The `code-review` skill in this repo is mattpocock's two-axis parallel-subagent version. Both are useful, at different times.

**Q: Why the "caveman-optional" badge?**
Owner talks like a smart caveman when asking Claude to save tokens. Skills themselves are written in normal English. Grug brain approve.

---

<p align="center">
  <sub>If a skill saves you 5 minutes twice a week, it's paid rent for the year.</sub>
</p>
