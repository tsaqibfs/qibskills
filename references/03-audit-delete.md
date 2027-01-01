# Phase 3: Audit, Prune & Quality Gate

Once all tests pass, run this mandatory checklist before finishing:

1. **Mandatory Delete-List**
   - Explicitly list dead code, unused imports, redundant wrappers, and obsolete comments introduced or uncovered during the task—then delete them and re-run tests.
2. **Security & Safety Gate**
   - Validate all external inputs at trust boundaries.
   - Check for race conditions, null/bounds errors, resource/memory leaks, and swallowed exceptions (`silent catch`).
3. **Anti-Slop UI/UX Gate (when touching frontend/native UI)**
   - Reuse existing design tokens, theme variables, and native primitives rather than adding heavy UI libraries.
   - Verify keyboard navigation, contrast, and explicit loading/empty/error states.