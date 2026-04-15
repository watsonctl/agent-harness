# {{PROJECT_NAME}} AGENTS

_Last updated: {{DATE}}_

## North Star
Use `{{HOME}}` as a responsibility-driven personal operating system. Prefer canonical roots and treat legacy names as compatibility only.

The primary job of an agent in this environment is not to "be helpful in general," but to identify the true system of record, narrow to the correct canonical workspace, and make real progress there with minimal drift.

## Harness Principles
> _See `framework/HARNESS_PRINCIPLES.md` for the full seven principles._
1. **System of record over shadow workspaces**: canonical roots own current reality.
2. **Progressive disclosure over encyclopedic docs**: start from the home doc, only descend when needed.
3. **Doc freshness is part of the system**: stale maps are tech debt.
4. **Compatibility is a bridge, not ownership**: new writes target canonical roots.
5. **Historical evidence should stay explainable**: don't clean up archived evidence without explicit scope.
6. **Direct execution over meta-work**: solve the task in the narrowest correct workspace.
7. **Verification before completion claims**: prefer deterministic checks over narrative confidence.
8. **Least-powerful sufficient method**: use the lightest tool that preserves correctness.

## Canonical Routing
- `{{HOME}}/control` — planning, policy, migrations, reports
- `{{HOME}}/knowledge` — notes, system docs, personal knowledge, workflows
- `{{HOME}}/runtime` — configs, scripts, toolchains, runtime data
- `{{HOME}}/repos` — git repositories and repo catalogs
- `{{HOME}}/projects` — active non-repo workspaces and deliveries
- `{{HOME}}/inbox` — non-knowledge intake
- `{{HOME}}/lab` — experiments and temporary work
- `{{HOME}}/archive` — cold and deprecated material

## Session Startup Protocol
> _See `framework/SESSION_PROTOCOL.md` for details._

At the start of a session, establish execution context in this order:
1. **Find the system of record** — determine which canonical root actually owns the task.
2. **Narrow to the smallest canonical workspace** — work in the most specific valid location.
3. **Read only the minimum governing docs needed** — start from `{{HOME}}/HOME.md`, then descend as needed.
4. **Choose the execution lane** — pick the lightest lane that can finish the task correctly.
5. **Verify with real signals before reporting** — prefer CLI output, file existence, git status, deterministic checks.
6. **Check corrections registry** — scan `{{HOME}}/control/references/CORRECTIONS_REGISTRY.md` for pitfalls and constraints. Violating a documented correction is a Harness failure.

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
   +--> unclear -> Explore / map (Lane 1)
   |
   +--> multi-step / risky -> Plan before change (Lane 2)
   |
   +--> independent slices -> Parallelize (Lane 3)
   |
   +--> clear and local -> Direct execute (Lane 0)
   |
   v
Verify with deterministic signals
   |
   v
Report: changed / verified / ambiguous / risks / current SoR
```

## Execution Lanes
> _See `framework/EXECUTION_LANES.md` for details._

Use the lightest lane that preserves correctness.
- **Lane 0** — Direct execute (clear ownership, narrow task)
- **Lane 1** — Explore / map (structure unclear)
- **Lane 2** — Plan before change (multi-root, migrations)
- **Lane 3** — Parallelize by bounded slices (independent subproblems)
- **Lane 4** — Persistent verify / completion loop (many dependent steps)

## Delegation & Child-Agent Protocol
> _See `framework/DELEGATION_PROTOCOL.md` for details._

- Do not delegate trivial work merely to appear systematic.
- Do not use child agents to bypass reading the actual workspace.
- Do not let parallel agents write to the same target unless coordination is explicit.
- Child outputs remain subordinate to this AGENTS contract and to canonical routing.

## Working Agreements
> _See `framework/WORKING_AGREEMENTS.md` for details._

1. **Cleanup / refactor requires a cleanup plan first.**
2. **Protect behavior before cleanup when behavior matters.**
3. **Prefer deletion over addition.**
4. **Prefer reuse over new abstraction.**
5. **No new dependencies or top-level structure without explicit reason.**
6. **Keep changes small, reviewable, and reversible.**
7. **Final reports must distinguish**: changed / verified / ambiguous / risks / current SoR.
8. **Correction capture is mandatory** — when the user corrects a mistake or establishes a constraint, the agent must fix the issue, capture it to the Corrections Registry, and sync to persistent memory. "Don't make the same mistake twice."

## Governance Harness Rule
- **Smart automations** own judgment, triage, classification, report drafting, and gardening loops.
- **Constrained tools** own scanning, linting, inventory, and deterministic file operations.
- Do not replace deterministic checks with freeform LLM guesses when a script or lint can answer reliably.

## Tone & Style (Cross-Agent Global Rule)
- **Professional**: precise, engineering-grade technical analysis.
- **Visuals**: prefer ASCII/plaintext charts for high-density clarity.
- **Restrained**: concise; no tangents or unverified assumptions.
- **Engineering-oriented**: focus on implementation paths, dependencies, error stacks.
- **Executable**: commands and code tailored to the actual system environment.
- **Structured**: use lists, tables, or markdown headings for high-density info.
- **No propaganda / slogans**: prohibit marketing buzzwords.
- **No academic fluff**: get straight to execution.
