# QibSkills (`qibskills`)

**A disciplined, zero-bloat AI software engineering workflow** combining structured planning and strict TDD, extreme code minimalism, interrogative specifications, security/anti-slop gates, cross-session memory, and a hybrid autonomous **Software Factory** (**Lauren Tan × Andrej Karpathy**).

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
```

---

## Installation

1. Clone or place this folder in `~/.agents/skills/qibskills/`.
2. Run the sync script to symlink it into Claude Code, OpenCode, Codex CLI, and Antigravity:
```sh
chmod +x ~/.agents/skills/qibskills/scripts/sync-skills.sh
~/.agents/skills/qibskills/scripts/sync-skills.sh
```

---

## Symlink Targets

| Platform | Global Skill Path | Invocation |
|---------|-------------|----------|
| Claude Code | `~/.claude/skills/qibskills` | `/qibskills [mode] <task>` |
| OpenCode | `~/.config/opencode/skills/qibskills` | `/qibskills [mode] <task>` |
| Codex CLI | `~/.codex/skills/qibskills` | `/qibskills` or `$qibskills` |
| Antigravity | `~/.gemini/antigravity/skills/qibskills` | `/qibskills [mode] <task>` |

---

## Usage & Modes

QibSkills uses `disable-model-invocation: true` so it consumes **zero context tokens** until you explicitly invoke it via slash command.

---

## Available Modes

- **`full` (Default):** Balanced minimalism + strict TDD + Delete-List + memory loop.
```text
/qibskills add JWT refresh token rotation to the auth middleware
```
- **`ultra`:** Maximum minimalism—zero new production files, zero new dependencies, minimum viable line diff.
```text
/qibskills ultra fix race condition in the worker queue
```
- **`factory`:** Activates the hybrid **Tan × Karpathy Software Factory** for multi-component greenfield builds (`SPEC.md` lock → autonomous test-driven loops → fresh-context adversarial review).
```text
/qibskills factory build a multi-language CLI task runner in Rust
```
- **`contrib`:** Enforces upstream repository conventions (`CONTRIBUTING.md`, clean minimal diffs, native linters/type-checkers) for external or large monorepos.
```text
/qibskills contrib fix memory leak in syscall handler
```
- **`review`:** Skips planning/coding and runs Phase 3 (**Delete-List**, security audit, and anti-slop UI check) on current changes.
```text
/qibskills review
```

*(Tip: Combine flags when needed, e.g., `/qibskills contrib factory <task>`).*

---

## Inspirations & Credits

QibSkills synthesizes patterns from open-source agent engineering workflows:

- **obra/superpowers** — Atomic planning, strict TDD, and systematic root-cause debugging.
- **DietrichGebert/ponytail** — ultra/full minimalism, Rule of Three, and mandatory Delete-Lists.
- **mattpocock/skills** & **KnowifyLab/Understand-Anything** — Interrogative specs (grill-with-docs) and dependency graph mapping.
- **addyosmani/agent-skills, pbakaus/impeccable,** & **nextlevelbuilder/ui-ux-pro-max-skill** — Security gates and anti-slop UI standards.
- **affaan-m/everything-claude-code** — Continuous cross-session memory loops.
- **Lauren Tan** & **Andrej Karpathy** — Deterministic multi-agent guardrails paired with metric-driven autonomous iteration loops.