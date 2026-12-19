# ostack

Personal skills for Claude Code and Codex, built around T3 Code.

```sh
git clone https://github.com/oyste/ostack.git ~/ostack
~/ostack/install.sh
```

Use `/swarm` in Claude Code or `$swarm` in Codex. Try `$swarm trace the failing tests by package` or `$full-stop fix the export retry bug`.

| Task | Skills |
|---|---|
| Plan | `sharpen` rewrites a prompt. `grill-me` asks about open decisions. |
| Understand | `why` traces past decisions. `improve-codebase-architecture` ranks refactors. |
| Build | `swarm` splits parallel work. `tdd` reproduces a bug before fixing it. |
| Simplify | `ponytail` keeps changes small. `ponytail-debt` lists shortcuts. |
| Check | `blast-radius` checks callers. `correct` prevents repeat mistakes. `benchmark-checklist` checks measurements. |
| Review | `council` runs parallel reviews. `sol-loop` iterates with one reviewer. |
| Ship | `full-stop` leaves the PR for you to merge. `full-send` merges after human approval and green checks. |
| Manage PRs | `file-pr` opens a PR. `babysit-pr` monitors CI and reviews. `leaving-pr-comments` formats replies. |
| Resume | `takeover` finishes existing work. `modernize` reassesses an old PR. `catch-up` can rebase active work or close obsolete PRs and issues. |
| Write | `unslop` edits prose. |

## Updates

Both clients link directly to [skills/](skills/). Edit once. Run `./install.sh` after adding or removing a skill. The post-merge hook does this on pull unless you use custom hooks.

GitHub workflows use authenticated `gh`. Outside T3 Code, PR watching also needs Python 3. Reviews depend on the models available in your session.

## Credits

Adapted from [tstack](https://github.com/t3dotgg/tstack) by Theo Browne, [pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan, and [ponytail](https://github.com/dietrichgebert/ponytail) by Dietrich Gebert.
`grill-me` and `improve-codebase-architecture` adapt [Matt Pocock’s skills](https://github.com/mattpocock/skills/tree/349eb107553f051004ac8fb48323ba4e0e804193/skills).

[MIT](LICENSE) · [Upstream licenses](licenses/)
