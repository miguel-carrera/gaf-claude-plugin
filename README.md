# GAF — Gitarius Automation Framework Plugin

This plugin packages all GAF skills as installable Claude Code automations. Use them to build, govern, validate, and deploy automation tasks following the GAF 3-phase lifecycle.

## Skills

| Skill | When to use |
|---|---|
| `gaf-workflow-orchestrator` | Start here for any GAF work — routes to the right skill and enforces phase order |
| `gaf-task-bootstrapper` | Scaffold Phase 1 artifacts for a new automation task |
| `gaf-complexity-decomposer` | Classify a task as SIMPLE / MID_COMPLEX / COMPLEX and produce a module plan |
| `gaf-manifest-doc-consistency-auditor` | Audit alignment across task-definition, manifest, automation-doc, and catalog |
| `gaf-schema-quality-gate` | Validate write operations against db-tables.sql, allowed-values, and data-dictionary |
| `gaf-validation-guardrails-node` | Apply all mandatory Node.js safety patterns to runtime code |
| `gaf-runtime-boundary-guard` | Detect and fix runtime reads of gaf-core-knowledge files |
| `gaf-shared-library-release-guard` | Enforce shared library immutability and guide versioned releases |
| `gaf-phase3-validation-runner` | Run the full Phase 3 checklist before promotion to Production |
| `gaf-predeploy-readiness-advisor` | Get a GO / NO-GO recommendation and the exact deploy command |

## The GAF 3-Phase Lifecycle

```
Phase 1: Intake & Documentation
  → gaf-task-bootstrapper, gaf-complexity-decomposer, gaf-manifest-doc-consistency-auditor

Phase 2: Implementation
  → gaf-validation-guardrails-node, gaf-schema-quality-gate,
    gaf-runtime-boundary-guard, gaf-shared-library-release-guard

Phase 3: Validation & Deployment
  → gaf-phase3-validation-runner, gaf-predeploy-readiness-advisor
```

Start with `gaf-workflow-orchestrator` and it will route you to the right skill for your current phase and intent.

## License

Copyright 2025 Miguel Carrera. Licensed under the [Apache License 2.0](LICENSE).
