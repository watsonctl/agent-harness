# Working Agreements

These agreements govern how AI agents behave within a harnessed environment.

## The Eight Agreements

1. **Cleanup / refactor requires a cleanup plan first** — before cleanup, refactor, relocation, or de-duplication work, state the intended scope, invariants, and rollback surface.

2. **Protect behavior before cleanup when behavior matters** — if an existing script, workflow, or route has important behavior and no deterministic guard exists, add or run the smallest practical verification before changing it.

3. **Prefer deletion over addition** — remove stale mirrors, duplicate docs, dead redirects, and redundant indirection before creating new structures.

4. **Prefer reuse over new abstraction** — reuse existing scripts, folder conventions, and governance patterns before introducing new ones.

5. **No new dependencies or new top-level structure without explicit reason** — avoid growing the operating system surface casually.

6. **Keep changes small, reviewable, and reversible** — especially for migrations, path rewrites, and compatibility-layer edits.

7. **Final reports must distinguish**:
   - what changed
   - what was verified
   - what remains ambiguous
   - what risks remain
   - where the current system of record now lives

8. **Correction capture is mandatory** — when the user corrects an AI mistake or establishes a new constraint, the agent must:
   (a) fix the immediate issue,
   (b) assess if the correction/constraint is generalizable (global → Corrections Registry, project-specific → repo AGENTS.md),
   (c) append it with date, category, and rationale,
   (d) if persistent memory is available (e.g., Engram), sync via `mem_save(type: correction)`.
   "Don't make the same mistake twice" — this includes both operational mistakes AND user-established architectural/behavioral constraints. Do not wait for the user to ask for this.
