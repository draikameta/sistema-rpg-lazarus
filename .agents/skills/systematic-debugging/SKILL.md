---
name: systematic-debugging
description: Use when encountering any bug, test failure, or unexpected behavior, before proposing fixes. Always investigate root cause first.
---

# Systematic Debugging

> **Core rule:** NO fixes without root cause investigation first. Symptom fixes waste time and create regressions.

## When to Use
Use for any bug, build error, test failure, UI/layout glitch, or integration issue — especially when a "quick fix" seems obvious or a previous attempt failed.

## The Four Phases

### Phase 1: Root Cause Investigation
1. **Read error messages completely** — compiler errors, line numbers, exit codes, stack traces.
2. **Reproduce consistently** — exact steps, command, or input that triggers the bug.
3. **Check recent changes** — `git diff`, `git log -n 5`, config or environment differences.
4. **Gather evidence across layers** — inspect inputs/outputs at each boundary (e.g., UI → domain → JSON file → Firestore) instead of guessing where it broke.
5. **Trace data flow backward** — find where the bad value originated and fix at the source.

### Phase 2: Pattern Analysis
1. Find similar **working** code in this repository.
2. Compare working vs broken completely — don't skim or assume a difference doesn't matter.
3. Check dependencies, ownership, and platform differences (Win32 vs Linux/GTK2).

### Phase 3: Hypothesis and Minimal Test
1. State one clear hypothesis: *"I think X is the root cause because Y."*
2. Test with the smallest single change — one variable at a time.
3. Verify the result before stacking more edits.

### Phase 4: Fix and Verify
1. Add or update a reproducing test in `tests/test_ucore.lpr` when applicable.
2. Implement one focused fix at the root cause (no bundled refactors).
3. Run verification (`verification-before-completion`): build + full test suite.

## Stop Signals
- If **3+ fixes fail** in a row, STOP and question the design/architecture before trying another patch.
- Red flags: *"just try this"*, *"quick fix for now"*, *"probably X"*, changing multiple unrelated things at once.
