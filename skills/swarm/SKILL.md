---
name: swarm
description: Split work across parallel agents and return one verified result.
disable-model-invocation: true
---

# Swarm

1. Define done. Split the task into independent slices. For a race, set the
   winning criteria first. If nothing can run in parallel, do it yourself.
2. Use native subagents and inherit the current model unless asked otherwise.
   In T3 Code, use `orchestrator_capabilities` and `delegate_task` for another
   provider, a background task, or a separate worktree. Follow the wait instructions.
3. Give each worker the goal, starting revision, scope, checks and evidence to
   return. Keep investigations read-only. Give each file one writer and isolate
   competing edits. Keep integration and PR actions with the lead.
4. Launch independent work together. Handle shared prerequisites yourself.
   Check findings against the code, integrate the changes and verify the result.
5. Report what worked, what failed and what you couldn't check. Cover missing
   slices yourself when possible. Never count missing evidence as a pass.
