---
name: verification-before-completion
description: Use when about to claim work is complete, fixed, or passing, before committing or creating PRs — requires fresh verification evidence first.
---

# Verification Before Completion

> **Core rule:** NO completion claims without fresh verification evidence from the current turn.

## Gate Function
Before claiming anything is done, fixed, passing, or ready:
1. **IDENTIFY** the command(s) that prove the claim.
2. **RUN** the full command fresh.
3. **READ** the complete output, exit code, and failure count.
4. **VERIFY** that the output actually confirms the claim.
   - If NO → report the actual status with evidence.
   - If YES → state the claim **with** the evidence.

## Standard Commands in This Repo
- **Build + tests:**
  ```bash
  lazbuild rpg.lpi && lazbuild tests/test_ucore.lpi && ./tests/test_ucore
  ```
  Requires exit code `0` and `Failures: 0`.
- **Git check before commit/push:**
  ```bash
  git status --short
  ```
  Ensure no binaries (`rpg`, `tests/test_ucore`) or gitignored secrets are staged.

## Common Traps
| Claim | Required Evidence | Not Sufficient |
|-------|-------------------|----------------|
| Tests pass | Fresh `./tests/test_ucore` output with `Failures: 0` | Previous run, "should pass" |
| Build succeeds | Fresh `lazbuild` exit code `0` | "Looks right", partial compile |
| Bug fixed | Re-tested original symptom passes | Changed code, assumed fixed |
| UI looks right | Screenshot/visual inspection when changed | Only compiling |
| Committed/pushed | `git log -1 --oneline` / push output | Assuming command succeeded |

## Red Flags
Avoid wording like *"should work"*, *"probably fixed"*, *"seems fine"*, or declaring success before running the check.
