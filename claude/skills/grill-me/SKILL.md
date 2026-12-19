---
name: grill-me
description: "Stress-test a plan before implementation. Interview the user about decisions the code and existing requirements leave open."
disable-model-invocation: true
---

# Grill me

Help the user decide what to build. Keep the interview in chat. Leave files,
tickets, and PRs untouched.

1. **Find the decision.** Restate the goal in one sentence. Read the relevant
   code, tests, and prior decisions first. If the plan is missing, ask for the
   outcome they want. Look up facts yourself and cite anything that rules out
   an option. Flag evidence you cannot access.
2. **Ask what changes the plan.** Start with the choice that rules out the most
   alternatives. Give a concrete case where the options behave differently,
   recommend one, and explain its cost. Ask one question at a time, grouping
   at most three independent choices when that saves a round. Wait for the
   answer before asking about anything that depends on it.
3. **Test the answer.** Apply it to a realistic failure or edge case. If it
   conflicts with an earlier decision, show the conflict and ask which outcome
   should win. Drop questions made irrelevant by the answer. Leave routine
   implementation details to the implementer.

For an export feature, ask “A row changes while the export is
retrying. Should the file reflect the original request time? I recommend
yes so retries produce the same file. The cost is keeping a snapshot until
the job finishes.”

Stop when the remaining choices no longer change observable behavior, scope,
or a costly commitment, or when the user asks to wrap up. If the plan was
already clear, skip the interview. Give a short brief with the decisions,
what stays out of scope, and an example an implementer can use as an
acceptance check. Label any unresolved choices. Leave implementation for a
separate request.
