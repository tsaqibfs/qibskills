# QibSkills (`qibskills`)

**A disciplined, zero-bloat AI software engineering workflow** combining structured planning and strict TDD (**Superpowers**), extreme code minimalism (**Ponytail**), interrogative specifications, security/anti-slop gates, cross-session memory, and a hybrid autonomous **Software Factory** (**Lauren Tan × Andrej Karpathy**).

Designed as a single-source-of-truth [Agent Skill](https://agentskills.io) compatible with **Claude Code**, **OpenCode**, **Codex CLI**, and **Antigravity**.

---

## Core Philosophy

1. **Interrogate Before Coding:** Map callers and dependencies first, then ask sharp clarifying questions to lock down edge cases before touching a single file.
2. **Strict RED → GREEN → REFACTOR:** Every behavior starts with a failing test, followed by the simplest code to pass.
3. **Relentless Minimalism:** Prefer standard libraries and existing project helpers. Avoid speculative abstractions (Rule of Three) and enforce a mandatory **Delete-List** after tests pass.
4. **Autonomous Factory Scaling:** Switch into `factory` mode for greenfield multi-package builds using deterministic contract locks and metric-driven iteration loops.
5. **Persistent Cross-Session Memory:** Capture architectural invariants and environment gotchas in `.agent-memory.md` so future sessions never repeat past mistakes.

---

## Directory Structure

```text
qibskills/
├── README.md
├── SKILL.md                      # Main router & workflow entrypoint
├── references/
│   ├── 01-interrogate.md         # Codebase graph mapping & grill-with-docs
│   ├── 02-lean-tdd.md            # Ponytail constraints & RED-GREEN-REFACTOR
│   ├── 03-audit-delete.md        # Delete-list, security gate, & anti-slop UI
│   ├── 04-memory-loop.md         # Cross-session .agent-memory.md updater
│   ├── 05-debug-bisect.md        # Conditional: root-cause debugging & bisect
│   ├── 06-repo-contrib.md        # Conditional: large-repo & upstream PR rules
│   └── 07-software-factory.md    # Conditional: Tan × Karpathy autonomous loop
├── scripts/
│   └── sync-skills.sh            # Symlinks skill into all 4 CLI tools
└── templates/
    └── .agent-memory.md          # Starter memory file for project roots