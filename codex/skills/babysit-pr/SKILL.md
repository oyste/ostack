---
name: babysit-pr
description: Monitor a pull request through review and CI. Use when the user asks to monitor, watch, or babysit a PR.
---

# Babysit PR

## Waiting

Handle current checks and comments first. Use one watcher per PR.
Never write your own polling or `sleep` loop.

- **In T3 Code** call `watch_pull_request` and end your turn. If a wake needs
  no action, end silently. Call `unwatch_pull_request` before handing off,
  blocking, or asking the user a question.
- **In standalone Codex** keep the target checkout as the working directory.
  Run the helper by absolute path, using the directory containing this
  `SKILL.md` as `$skill_dir`. For example, run
  `"$skill_dir/scripts/pr-wait" "$pr_url" --until green` with the full PR URL.
  Keep the shell session alive and read its output until the helper exits.
  Exit 0 means the requested condition was met or the PR merged, 1 needs
  attention, and 2 indicates invalid input or a duplicate watcher.
  Use `ready` only when CI and either Greptile or Macroscope run. Use `green`
  for CI alone and `any-change` for a pending review. Skip waiting for checks
  the repo doesn't run. Recheck live reviews and merge requirements after exit.

If watching fails on GitHub rate limits, check
`gh api rate_limit --jq .resources.graphql` and use REST endpoints
(`gh api repos/<owner>/<repo>/pulls/<n>` and `.../commits/<sha>/check-runs`)
when GraphQL is low.

## Reviews and CI

- Act only on checks and comments newer than the latest push. Verify every bot
  finding against the code before changing anything, and separate real breaks
  from CI flakes.
- Read `.macroscope/check-run-agents/*.md` if present before replying to
  Macroscope findings.
- CodeRabbit is advisory: fix real bugs it catches, but never wait for it or
  hold a merge on it.
- Dismiss false positives or low-value asks with a written reason and resolve
  the thread (`leaving-pr-comments`).
- Keep the PR small: prove each fix, keep a permanent test only if it clears
  the repo's testing bar, and prefer deleting or narrowing code. If review
  fixes start growing the PR meaningfully, stop immediately and check with the
  user.

## Base branch and merge

- Run `git fetch` and check the PR's base branch before calling it ready or merging
  (`watch_pull_request` alerts on conflicts, not `BEHIND`). Rebase if `BEHIND`,
  `DIRTY`, or if new base commits touch this PR's files.
- If another PR makes this one obsolete, unwatch, report it, and ask before
  closing unless closure was authorized.
- Merge only if explicitly requested; otherwise unwatch and report that the PR
  is ready.
