# Task Contract & Role Boundaries

> _Inspired by Charlie Munger's inversion thinking: "Tell me where I'm going to die, so I'll never go there."_

## North Star
Only **real delivery, real verification, and real reuse** count as progress.
Do NOT count "more architecture diagrams, more internal scoring, or more elaborate internal systems" as progress.

## Four-Role Model

### Role Boundaries

| Role | Must Do | Must NOT Do |
|---|---|---|
| **Planner** | Set goals, cut scope, issue task contracts, make final decisions | Change direction mid-flight, override everyone retroactively |
| **Analyst** | Analyze bottlenecks, provide ≤2 alternatives, flag risks | Write code, modify implementation directly |
| **Executor** | Implement within specified file scope, write tests, provide evidence | Rewrite architecture, expand task boundary |
| **Verifier** | Run commands, verify artifacts, give pass/conditional/fail | Redesign during verification, secretly fix code |

### Anti-Patterns
- Planner who keeps changing direction = project will never ship
- Analyst who writes code = scope creep disguised as "helpfulness"
- Executor who redesigns = boundless expansion
- Verifier who fixes code = verification becomes unreliable

## Task Contract Minimum (All Required)

Every task contract must specify:

1. **Objective**: Solves exactly ONE north-star problem
2. **In-scope files**: Which files may be modified
3. **Out of scope**: What must NOT be done as a side-effect
4. **Acceptance criteria**: Test / smoke test / screenshot / artifact
5. **Stop conditions**: When to report back instead of continuing
6. **Delivery evidence**: Diff, command output, generated files, failure points

## Hard Gates

- **No acceptance criteria → no work starts**
- **No test/screenshot/artifact → not considered complete**
- **Verifier doesn't pass → no progression to next phase**
- **Only one north-star goal per phase**
- **No horizontal expansion without real user feedback**

## Munger Inversion Self-Check

At any point when feeling stuck or "busy but unproductive," invert:

- **If I wanted this project to definitely fail, what would I keep doing right now?** (Am I on that path?)
- **Am I optimizing something that produces real output, or something that just looks like "I'm working hard"?**
- **Is this task once again disguising "clever discussion" as "real progress"?**

## Default Execution Order

```
Planner → (if needed) Analyst → Executor → Verifier → Planner closes the loop
```
