# Delegation & Child-Agent Protocol

Delegation is permitted only when it materially improves quality, speed, or correctness.

## Leader Responsibilities

The leader agent must:
1. Identify the canonical root and smallest valid workspace first.
2. Assign a bounded objective, not a vague topic.
3. Assign explicit read/write scope.
4. Define the expected output artifact or verification signal.
5. Consolidate results back into the canonical owner workspace.

## Child-Agent Rules

A child agent must:
1. Stay inside the assigned scope.
2. Not invent a new ownership location.
3. Not widen scope silently.
4. Report blockers, ambiguity, and handoff recommendations upward.
5. Not rewrite the global plan on its own.

## Hard Delegation Constraints

- Do not delegate trivial work merely to appear systematic.
- Do not use child agents to bypass reading the actual workspace.
- Do not let parallel agents write to the same target unless coordination is explicit.
- Prefer at most a few concurrent slices; do not create a swarm for a small task.
- Child outputs remain subordinate to the root AGENTS contract and to canonical routing.
