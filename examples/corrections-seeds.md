# Example: Corrections Registry Seed Entries

These are sanitized examples showing the kind of entries that belong in a Corrections Registry.

---

## Pitfall Examples

### P-001 | Docker Compose Environment Variable Reload
- **Date**: 2026-04-14
- **Error**: Used `docker compose restart` to apply `.env` changes
- **Correct approach**: Use `docker compose up -d` — `restart` only restarts containers with old env vars; `up -d` reloads `.env`
- **Impact**: Production service ran with stale config, triggered Internal Server Error

### P-002 | rsync Deployment Overwrites Server .env
- **Date**: 2026-04-14
- **Error**: `rsync` synced code without excluding `.env`, overwriting production credentials
- **Correct approach**: Always include `--exclude='.env'` in rsync commands, or protect `.env` in the deployment SOP
- **Impact**: Production credentials lost, service outage

### P-003 | Test Fixture Content Mismatch
- **Date**: 2026-04-14
- **Error**: Fixture filename referenced Standard A, but content was accidentally populated with Standard B text
- **Correct approach**: Cross-validate filename vs content entity after creating/updating fixtures
- **Impact**: Test cases ran against wrong data, results unreliable

---

## Constraint Examples

### C-001 | No Fake State in Frontend-Backend Integration
- **Date**: 2026-04-15
- **Constraint**: When a task involves frontend-backend coordination, **never mock/hardcode state on the frontend to bypass the backend**. If the backend API isn't ready: (a) complete the backend first, or (b) explicitly mark as stub and inform the user — don't silently fake it
- **Reason**: Fake state hides integration problems, causing massive rework during actual integration
- **Scope**: Global

### C-002 | Four-Role Hard Boundaries
- **Date**: 2026-03-19
- **Constraint**: Planner/Analyst/Executor/Verifier roles must not cross boundaries (see Task Contract)
- **Reason**: Role confusion leads to scope creep and unproductive divergence
- **Scope**: Global

### C-003 | Deterministic Logic Not Delegated to LLM
- **Date**: 2026-04-12
- **Constraint**: Judgments solvable by code/scripts/config must not be left for the model to guess
- **Reason**: Harness Engineering Principle #2
- **Scope**: Global
