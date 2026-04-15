# Corrections Registry

> [!warning] Mandatory Read
> All AI agents MUST be aware of this file at session startup.
> Violating a documented entry is a Harness failure.

This file is an **append-only** corrections registry with two sections:

1. **Known Pitfalls** — operational/coding errors that have occurred before; must not be repeated
2. **Constraint Ledger** — explicit architectural/behavioral constraints from the user; must not be violated

Each entry should also be synced to persistent memory (e.g., Engram `mem_save(type: correction)`) when available.

---

## Part 1: Known Pitfalls

Past errors. Repeating = Harness failure.

<!-- Add entries using the template below -->

---

## Part 2: Constraint Ledger

User-established constraints. Violating = breach of contract.

<!-- Add entries using the template below -->

---

## Entry Templates

### Pitfall Template
```markdown
### P-NNN | [Short Title]
- **Date**: YYYY-MM-DD
- **Error**: [What went wrong]
- **Correct approach**: [What should be done instead]
- **Impact**: [What consequences occurred]
```

### Constraint Template
```markdown
### C-NNN | [Short Title]
- **Date**: YYYY-MM-DD
- **Constraint**: [Specific constraint content]
- **Reason**: [Why this constraint exists]
- **Scope**: Global / [Specific project]
```

## Maintenance Rules

1. **Append-only** — do not delete existing entries, only add new ones
2. **Sync to persistent memory** — `mem_save(type: correction, project: relevant-project)` when available
3. **Project-specific pitfalls/constraints** — put in the relevant repo's `AGENTS.md`, keep only global entries here
4. **IDs are not recycled** — P-NNN / C-NNN increment, never reuse
