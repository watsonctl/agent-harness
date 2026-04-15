# Example: Root AGENTS.md (Sanitized)

This is a sanitized version of a real root `AGENTS.md` in active production use.

All paths have been replaced with `{{HOME}}` variables. The actual deployment uses absolute paths like `/home/username`.

> See `templates/AGENTS.template.md` for the deploy-ready version.

---

## What this file does in practice

1. **Session startup**: Every AI agent reads this file first. It tells the agent where things live, how to behave, and what mistakes to avoid.

2. **Corrections registry check**: Step 6 of the session protocol forces the agent to read documented pitfalls and constraints before starting work.

3. **Execution lane selection**: Instead of over-planning everything, the agent picks the lightest execution approach that preserves correctness.

4. **Mandatory correction capture**: When a user corrects the agent, the agent must capture the correction structurally — not just acknowledge it in chat.

## Observed benefits

- Agents stopped repeating deployment mistakes (docker compose restart vs up -d) after they were documented as P-001
- Frontend-backend integration quality improved after C-001 was established
- "Scope creep" reduced significantly after four-role boundaries were formalized
- Session startup time decreased because agents no longer need to explore the entire filesystem

## Common customization points

| Section | What to customize |
|---|---|
| Canonical routing | Your directory structure |
| Session protocol step 3 | Your home governance doc path |
| Tone & Style | Your preferred communication style |
| Execution lanes | Add/remove lanes based on your workflow |
