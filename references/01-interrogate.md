# Phase 1: Interrogate & Map Context

Before designing or writing any code:

1. **Codebase Graph Mapping**
   - Read `.agent-memory.md` if present at the project root.
   - Locate target files, trace upstream callers and downstream dependencies, and identify module boundaries.
2. **Requirement Audit (YAGNI)**
   - Separate explicit user requirements from unstated assumptions.
   - Reject speculative features, config flags, or extensibility hooks not requested.
3. **Interrogative Spec (`grill-with-docs`)**
   - If requirements and edge cases are 100% unambiguous, output a concise 3–5 line execution plan and ask for a quick go-ahead.
   - If any ambiguity exists, ask **up to 3–5 targeted questions** (provide concrete A/B options where helpful).
   - **Hard Stop:** Do not proceed to Phase 2 until the user answers.