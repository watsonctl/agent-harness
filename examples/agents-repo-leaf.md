# Example: Repo-Level AGENTS.md (Leaf Contract)

This example shows a lightweight `AGENTS.md` for a specific git repository.

It inherits the root governance contract and only adds repo-specific execution rules.

---

```markdown
# my-api-service AGENTS

_Last updated: 2026-04-15_

## Inherit first
- `{{HOME}}/AGENTS.md`

Inherit root governance, execution lanes, and working agreements from the root contract.

## What this repo does
A REST API service for [domain]. Built with Python/FastAPI, deployed via Docker Compose.

## Local execution rules
1. Always run tests before committing: `pytest tests/ -v`
2. Do not modify `alembic/versions/` without running `alembic upgrade head` first.
3. `.env` is server-specific and must NEVER be committed or synced via rsync.

## Repo-specific corrections

### P-R001 | Alembic Migration Ordering
- **Date**: 2026-04-10
- **Error**: Created a new migration without checking the current head, causing branch conflicts
- **Correct approach**: Always run `alembic heads` before `alembic revision`
- **Impact**: Migration chain broke, required manual merge

### C-R001 | API Response Schema Stability
- **Date**: 2026-04-12
- **Constraint**: Existing API response fields must not be renamed or removed without a deprecation period
- **Reason**: External consumers depend on field names
- **Scope**: This repo

## Key files
- `src/main.py` — application entry point
- `src/api/` — route handlers
- `tests/` — pytest test suite
- `docker-compose.yml` — deployment config
- `.env.example` — environment variable template (not the real .env)
```
