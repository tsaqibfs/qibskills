# Conditional Module: Hybrid Software Factory (Tan × Karpathy)

Active when `$ARGUMENTS` includes `factory` or targets a greenfield multi-component build:

1. **Contract & Spec Lock (Lauren Tan — Deterministic Guardrails)**
   - After Phase 1 interrogation, freeze a concise `SPEC.md` (inputs, outputs, invariants, and acceptance criteria) plus an automated verification command (`TEST_CMD`).
   - Partition work into isolated, dependency-ordered work packages so subagents never collide on the same files.

2. **Autonomous Iteration Loop (Andrej Karpathy — Metric-Driven Loop)**
   - For each work package, run an autonomous loop up to 5 iterations before escalating:
     `Implement Minimal Slice → Run TEST_CMD & Benchmarks → Keep if Green & Cleaner, Revert if Regressed`.
   - Maintain a concise `FACTORY_LOG.md` tracking iteration outcomes, failures, and rollback reasons.

3. **Adversarial Review & Anti-Bloat Gate (Ponytail × Superpowers)**
   - Spawn a fresh review pass (clean context) checking the diff against `SPEC.md`, running the `03-audit-delete.md` **Delete-List**, and enforcing zero speculative abstractions.
   - Clean up temporary factory logs or merge key insights into `.agent-memory.md` upon completion.