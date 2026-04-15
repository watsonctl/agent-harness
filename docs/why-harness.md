# Why Harness Engineering?

> _Source: [OpenAI — Harness Engineering](https://openai.com/index/harness-engineering/)_

## The Core Insight

```
Agent = Model + Harness
```

A raw LLM is not an agent. It becomes one when a **harness** is built around it — the system layer providing tools, configuration, guardrails, orchestration logic, context management, and verification mechanisms.

**The model provides reasoning; the harness determines reliability.**

## The Problem This Solves

Without a harness, AI agents exhibit these failure modes:

| Failure | Root Cause | Harness Solution |
|---|---|---|
| Repeating mistakes | Corrections stay in chat context, evaporate after session ends | Corrections Registry with mandatory session check |
| Violating user constraints | Constraints expressed verbally, not structurally captured | Constraint Ledger (append-only, machine-readable) |
| Over-planning / scope creep | No execution lane selection; everything treated as "complex" | Execution Lanes (lightest sufficient method) |
| Ignoring workspace boundaries | Agent can't tell which directory owns the task | System of Record + canonical routing |
| False completion claims | Agent says "done" without verification | Deterministic verification as mandatory step |
| Role confusion | Agent simultaneously plans, codes, and reviews | Four-role model with hard boundaries |

## Key Shift: Guardrails Are Engineering, Not Prompts

❌ **Prompt-based approach**: "Please don't repeat mistakes. Please check your work."

✅ **Harness-based approach**: 
- Corrections Registry file that agents are forced to read at step 6
- Lint scripts that validate AGENTS.md structure
- Working agreement that mandates correction capture
- Execution lanes that prevent over-engineering

The difference: prompts are suggestions; harness structures are constraints.

## References

- [OpenAI — Harness Engineering](https://openai.com/index/harness-engineering/)
- [Martin Fowler — Agentic Software Engineering](https://martinfowler.com/)
- Charlie Munger's Inversion Principle applied to AI agent governance
