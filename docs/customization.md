# Customization Guide

## Step 1: Directory Structure

The default template assumes this canonical routing:

```
{{HOME}}/
├── control/     — policy, governance, references
├── knowledge/   — notes, docs, workflows
├── runtime/     — configs, scripts, toolchains
├── repos/       — git repositories
├── projects/    — active non-repo work
├── inbox/       — intake zone
├── lab/         — experiments
└── archive/     — cold storage
```

**To customize**: Edit the "Canonical routing" section in your deployed `AGENTS.md`. Add, remove, or rename roots to match your filesystem.

## Step 2: Session Protocol

The six startup steps are designed to be universal. Customization points:

| Step | What to customize |
|---|---|
| Step 3 (Read docs) | Change the home doc path to your actual entry point |
| Step 6 (Corrections) | Change the registry path if you put it somewhere else |

## Step 3: Execution Lanes

The five lanes (0–4) cover most workflows. If you have a specialized workflow (e.g., CI/CD pipeline), consider adding a Lane 5 with clear criteria.

## Step 4: Tone & Style

The default tone is engineering-focused, concise, and no-nonsense. To customize:
- Remove/add style bullets to match your team's preferences
- This section is the ONLY place style rules should live (not in sub-AGENTS.md files)

## Step 5: Corrections Registry

Start empty and grow organically. Tips:
- Don't pre-populate with hypothetical pitfalls — only real mistakes that actually happened
- Add constraints only when the user explicitly establishes them
- Review quarterly and archive entries that are no longer relevant

## Step 6: Tool-Specific Supplements

If you use multiple AI tools (Claude, Gemini, Cursor, etc.), each tool may need a thin supplement:

```
~/.claude/AGENTS.md       → "Inherit from ~/AGENTS.md. Tool-specific: ..."
~/.gemini/AGENTS.md       → "Inherit from ~/AGENTS.md. Tool-specific: ..."
```

These supplements should NEVER redefine global rules. They only add tool-specific reminders.

## Step 7: Persistent Memory (Optional)

The framework works without persistent memory, but adding Engram (or equivalent) enables:
- Cross-session correction search
- Automatic correction sync
- Session summary capture

If you don't use persistent memory, the Corrections Registry file alone provides the feedback loop.
