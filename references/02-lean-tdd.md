# Phase 2: Lean Plan & TDD Execution

1. **Ponytail Minimalism Constraints**
   - **`full` mode:** Prefer language stdlib and existing repo helpers. Create a new abstraction/helper only when the exact pattern repeats 3+ times (Rule of Three).
   - **`ultra` mode:** Zero new production files, zero new dependencies, and minimal line diff. Inline logic where clearer than indirection.
2. **Strict RED → GREEN → REFACTOR**
   - **RED:** Write a focused failing test that locks in the expected behavior. Run it to verify it fails for the right reason.
   - **GREEN:** Write the simplest, most direct code to make the test pass. Do not over-engineer.
   - **REFACTOR:** Remove duplication and clarify naming while keeping all tests green.
3. **Compressed Output Protocol**
   - Report progress between steps in at most 3 terse bullet points. Omit conversational filler.