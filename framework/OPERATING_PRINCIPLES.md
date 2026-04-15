# Operating Principles Card

> **North Star: Only real delivery, real verification, and real reuse count as progress.**

1. **Real progress > internal polish** — don't count "more architecture diagrams, more mutual scoring, or more elaborate internal systems" as product progress. If it can't be directly consumed by the core system or user, stop immediately.

2. **System of record over shadow workspaces** — Canonical roots own current reality. `Downloads`, historical drafts, or compatibility-only symlinks are staging areas or bridges — never build on top of them.

3. **Narrowest canonical workspace** — When working, always choose the narrowest system root that precisely matches the task (specific repo > projects > knowledge, etc.). Never choose a broad root or compatibility layer.

4. **Write judgment into structure** — Don't keep architectural decisions and important rules only in your head or in chat history. After changing core logic, also capture it in `AGENTS.md`, validation rules, or governance docs.

5. **Smart automation, constrained tools** — Let the agent handle understanding, adjudication, and workflow closure. Let scripts handle scanning, linting, and testing. Never delegate deterministic questions back to an LLM to guess.

6. **Progressive disclosure** — Keep the top-level map short and trustworthy (e.g., `HOME_CATALOG`, `INDEX`). Let readers drill down on demand. Don't create encyclopedic top-level documents.

7. **Gardening > one-time big cleanup** — Long-term system health comes from "fixing a bit of rot each time you touch code (via lint/automation)," not "stopping all business to do months of refactoring." Tolerate historical residuals until they actually impact current development.

## Munger Inversion Self-Check

Whenever a task feels stuck or feels like "busywork," ask the inverse:

- **If I wanted this project to definitely fail, what would I keep doing right now?** (Am I on that path?)
- **Am I optimizing something that produces real output, or something that merely disguises itself as "I'm working hard"?**
