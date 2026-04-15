# Execution Lanes

Use the lightest lane that preserves correctness.

## Lane 0 — Direct Execute
Use when:
- ownership is clear
- workspace is clear
- task is narrow and low-risk
- deterministic execution is available

Default posture: do the work directly.

## Lane 1 — Explore / Map
Use when:
- the relevant workspace is known but local structure is unclear
- you need inventory, search, dependency/path mapping, or doc routing
- you are still establishing what the real system of record is

Output should be a short map, not a long essay.

## Lane 2 — Plan Before Change
Use when:
- the task spans multiple canonical roots
- the task involves migrations, cleanup, or policy-sensitive changes
- there are tradeoffs, sequencing concerns, or rollback concerns

Output should be a minimal executable plan, not abstract strategy.

## Lane 3 — Parallelize by Bounded Slices
Use when:
- the task contains independent subproblems with clear boundaries
- parallel work materially improves speed or quality
- each slice can be assigned a distinct read/write scope

Parallelism is allowed only after ownership and scope are stable.

## Lane 4 — Persistent Verify / Completion Loop
Use when:
- the task has many dependent steps
- the main risk is false completion
- repeated verification is needed before declaring done

This lane is for finishing, validating, and closing loops — not for aimless persistence.

## Selection Flow

```text
Task arrives
   |
   v
Is ownership clear + task narrow + low-risk?
   |
   +--> YES --> Lane 0 (Direct execute)
   |
   +--> NO: structure unclear? --> Lane 1 (Explore / map)
   |
   +--> NO: multi-root / migration? --> Lane 2 (Plan before change)
   |
   +--> NO: independent slices? --> Lane 3 (Parallelize)
   |
   +--> NO: many dependent steps? --> Lane 4 (Persistent verify)
```
