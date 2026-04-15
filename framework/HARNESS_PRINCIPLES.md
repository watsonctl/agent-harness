# Harness Engineering Principles

> _Source: [OpenAI — Harness Engineering](https://openai.com/index/harness-engineering/)_

## Core Formula

```
Agent = Model + Harness
```

The model provides reasoning capability, but **the Harness determines the agent's output quality** — the system layer built around the model: tools, configuration, guardrails, orchestration logic, context management, and verification mechanisms.

## The Seven Principles

### 1. The Harness Determines Reliability
- Model capabilities are probabilistic; the Harness constrains probabilistic output into deterministic behavior.
- Engineering effort should prioritize the Harness layer, not just pursuing stronger models.

### 2. Deterministic Logic Must Not Be Delegated to LLMs
- If a judgment can be resolved by code, rules, or configuration, don't let the model guess.
- Models handle understanding, planning, and adjudication; tools handle comparison, validation, routing, and verification.

### 3. Configuration-Driven Over Hard-Coded
- Externalize behavior rules, review standards, and routing logic into YAML/JSON registries.
- The registry is the System of Record; code references the registry rather than defining rules by itself.

### 4. Declarative State vs Runtime State
- The registry describes "what should be" (desired state).
- Runtime describes "what actually is."
- Governance = continuously comparing drift between the two and driving alignment.

### 5. Guardrails Are Engineering Structures, Not Prompts
- Input validation, output format constraints, timeouts, retries, and fallbacks must be implemented in the Harness layer.
- Do NOT use "please don't..." in a system prompt as a substitute for engineered boundaries.

### 6. Observability
- The Harness must produce auditable execution evidence (logs, diffs, verification command outputs).
- "Done" is not done; "verified and passed" is done.

### 7. Iterative Feedback Loop
- When an agent makes a mistake or the user establishes a new constraint, treat it as a signal to improve the Harness.
- Corrections must not remain only in the current session's chat context — they must be structurally captured.
- "Don't make the same mistake twice" covers two categories: operational errors (Pitfalls) and architectural/behavioral constraint violations (Constraints).
- Do NOT use "please don't..." in prompts as a substitute for a structured corrections registry.
