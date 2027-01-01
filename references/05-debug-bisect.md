# Conditional Module: Root-Cause Debugging

Active when fixing bugs, crashes, regressions, or recurring test failures:

1. **No Guessing:** Never apply speculative patches before proving the root cause.
2. **Minimal Reproduction:** Isolate the smallest possible test case or CLI command that reliably triggers the failure.
3. **Execution Bisect:** Trace data and state transitions from entry point to failure point to pinpoint the broken invariant.
4. **Surgical Patch:** Fix only the root cause with minimal diff, then verify the reproduction test flips from RED to GREEN.