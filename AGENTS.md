# agent-harness AGENTS

_Last updated: 2026-04-15_

This repository is the canonical source for the agent-harness governance framework.

## What belongs here
- Generalizable governance framework docs (not user-specific config)
- Templates with `{{variable}}` placeholders (not hard-coded paths)
- Sanitized examples (no real credentials, paths, or project names)
- Generic scripts (bootstrap, lint)

## What does NOT belong here
- Real user home directory paths
- API keys, credentials, or tokens
- Private project names or business data
- User-specific corrections (those go in the deployed registry)

## Development rules
1. All templates must use `{{HOME}}`, `{{USER}}`, `{{DATE}}`, `{{PROJECT_NAME}}` placeholders.
2. All examples must be sanitized before commit.
3. Framework docs should be written in English with clear, direct language.
4. Scripts must work on both macOS and Linux (use portable shell constructs).
