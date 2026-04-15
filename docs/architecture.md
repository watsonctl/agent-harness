# Architecture

## How the Pieces Fit Together

```
┌─────────────────────────────────────────────────────────┐
│                     Your Home Directory                  │
│                                                         │
│  ┌─────────────┐   reads    ┌──────────────────┐       │
│  │  AI Agent    │◄──────────│   AGENTS.md       │       │
│  │  (any tool)  │           │   (root contract) │       │
│  └──────┬───────┘           └────────┬─────────┘       │
│         │                            │                   │
│         │ session step 6             │ references        │
│         │                            ▼                   │
│         │              ┌──────────────────────────┐     │
│         ├─────────────►│  CORRECTIONS_REGISTRY.md  │     │
│         │   reads      │  (pitfalls + constraints) │     │
│         │              └──────────────────────────┘     │
│         │                                               │
│         │ correction    ┌──────────────────┐            │
│         ├──────────────►│  Persistent      │            │
│         │   captured    │  Memory (Engram) │            │
│         │               └──────────────────┘            │
│         │                                               │
│         │ works in      ┌──────────────────┐            │
│         └──────────────►│  Canonical       │            │
│                         │  Workspace       │            │
│                         │  (repos/projects)│            │
│                         └──────────────────┘            │
└─────────────────────────────────────────────────────────┘
```

## Component Relationships

| Component | Role | File |
|---|---|---|
| Root AGENTS.md | Harness contract — defines agent behavior | `~/AGENTS.md` |
| Corrections Registry | Known pitfalls + user constraints | `~/control/references/CORRECTIONS_REGISTRY.md` |
| Governance | High-level policies and operational model | `~/control/GOVERNANCE.md` |
| Persistent Memory | Cross-session searchable memory (optional) | Engram or equivalent |

## Data Flow

```
User correction → Agent fixes issue
                      │
                      ├──► Corrections Registry (append P/C entry)
                      │
                      ├──► Persistent Memory (mem_save type:correction)
                      │
                      └──► Repo AGENTS.md (if project-specific)
                                │
                                ▼
              Next session startup step 6 reads all of these
                                │
                                ▼
                    Agent avoids repeating the mistake
```

## Layered AGENTS.md Architecture

```
~/AGENTS.md                          ← Root governance (global)
   │
   ├── ~/control/AGENTS.md           ← Directory routing layer
   │
   ├── ~/repos/my-api/AGENTS.md      ← Leaf: repo execution contract
   │
   └── ~/.claude/AGENTS.md           ← Tool supplement layer
```

Rules:
- Each layer inherits from the one above
- Lower layers only add local execution rules
- Style/tone only lives in the root
- Corrections can exist at any layer but must not conflict
