# Session Startup Protocol

At the start of every AI session, establish execution context in this order:

## The Six Steps

1. **Find the system of record** — determine which canonical root actually owns the task.
2. **Narrow to the smallest canonical workspace** — work in the most specific valid location, not the broadest top-level folder.
3. **Read only the minimum governing docs needed** — start from the home governance doc, then only descend as needed.
4. **Choose the execution lane** — do not over-plan by default; pick the lightest lane that can finish the task correctly. (See `EXECUTION_LANES.md`.)
5. **Verify with real signals before reporting** — prefer CLI output, file existence, git status, lint/test scripts, metadata queries, and deterministic checks.
6. **Check corrections registry** — scan the Corrections Registry for pitfalls and constraints relevant to the current task domain. Violating a documented correction or constraint is a Harness failure.

When ambiguity remains after these steps, classify conservatively and record the decision.

## Flow Diagram

```text
User task
   |
   v
Find System of Record
   |
   v
Choose canonical root
   |
   v
Narrow to smallest valid workspace
   |
   v
Check Corrections Registry (pitfalls + constraints)
   |
   +--> unclear -> Explore / map
   |
   +--> multi-step / risky -> Plan before change
   |
   +--> independent slices -> Parallelize by bounded slices
   |
   +--> clear and local -> Direct execute
   |
   v
Verify with deterministic signals
   |
   v
Report: changed / verified / ambiguous / risks / current SoR
```
