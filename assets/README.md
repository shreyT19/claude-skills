# Assets

Drop GIFs and images referenced by the root README here.

Expected files (referenced from `../README.md`):

- `hero.gif` — top hero GIF (something fun; suggested vibes: cats coding, "this is fine" dog, or your own screen recording of skills in action)
- `alias-demo.gif` — short screen recording showing an alias being invoked in Claude Code
- `sync-demo.gif` — short recording of `./scripts/sync-upstream.sh` running

## Where to get GIFs

- Record with [Kap](https://getkap.co/) or [LICEcap](https://www.cockos.com/licecap/) → export as GIF
- Grab from Giphy / Tenor — just save the `.gif` file into this dir
- Convert MP4 → GIF: `ffmpeg -i input.mp4 -vf "fps=15,scale=720:-1" hero.gif`

Keep files under **~5 MB** each so the repo doesn't bloat.
