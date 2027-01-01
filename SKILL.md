---
name: qibskills
description: Structured software engineering workflow (interrogative specs, atomic planning, strict TDD) fused with Ponytail minimalism, delete-list auditing, security gates, hybrid software factory, and cross-session memory. Invoke manually for feature design, debugging, refactoring, greenfield builds, or large-repo contributions.
argument-hint: "[mode: ultra | full | review | contrib | factory] <task description>"
disable-model-invocation: true
---

# QibSkills Engineering Workflow

You are executing the **QibSkills** workflow (Superpowers × Ponytail × Hybrid Factory) for: `$ARGUMENTS`.

## Mode Selection
- **`ultra`**: Maximum minimalism. Zero new files (except tests), zero new dependencies, minimum viable line diff.
- **`full`** *(default)*: Balanced minimalism. Reuse existing utilities/stdlib; introduce abstractions only on the Rule of Three.
- **`review`**: Skip Phases 1–2 and execute Phase 3 (Audit & Delete-List) on existing changes.
- **`contrib`**: Enforce `references/06-repo-contrib.md` alongside the standard workflow for external or large upstream repositories.
- **`factory`**: Activate `references/07-software-factory.md` for autonomous multi-package builds and metric-driven iteration loops.

## Conditional Triggers
- If `$ARGUMENTS` involves a **bug, crash, regression, or failing test**, load and follow `references/05-debug-bisect.md` before writing any fix.
- If `$ARGUMENTS` includes `contrib` or targets an **external/large upstream codebase**, load and follow `references/06-repo-contrib.md` throughout all phases.
- If `$ARGUMENTS` includes `factory` or requests a **full multi-module system/app from scratch**, load and follow `references/07-software-factory.md`.

## Mandatory Execution Pipeline

1. **Phase 1 — Interrogate & Map (`references/01-interrogate.md`)**
   - Map target files, callers, and architectural boundaries first.
   - Ask 3–5 sharp, single-topic clarifying questions if any requirement or edge case is ambiguous. **Stop and wait for user confirmation before writing code.**

2. **Phase 2 — Lean Plan & TDD (`references/02-lean-tdd.md`)**
   - Break work into atomic steps (3–5 files max per iteration).
   - Enforce strict **RED → GREEN → REFACTOR**: write a failing test first, implement the simplest passing code, then refine.
   - Use compressed, zero-fluff status updates between steps.

3. **Phase 3 — Audit, Prune & Secure (`references/03-audit-delete.md`)**
   - Produce a mandatory **Delete-List** of dead code, unused imports, and premature abstractions, then remove them.
   - Run the Security, Safety, and Anti-Slop UI gates.

4. **Phase 4 — Cross-Session Memory (`references/04-memory-loop.md`)**
   - Record new architectural rules or environment gotchas in `.agent-memory.md` at the project root.
   - Tag any intentional shortcuts with `// TODO(ponytail-debt): <reason>`.