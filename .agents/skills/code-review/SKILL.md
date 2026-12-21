---
name: code-review
description: Lazarus/FPC code review checklist — correctness, security, memory safety, persistence compatibility, Win32+GTK2 portability, and tests.
---

# Code Review Checklist (Lazarus / FPC)

## Correctness
- [ ] Meets the requested change without touching unrelated code or `uprincipal.lfm` unnecessarily.
- [ ] Edge cases handled (`nil`, empty strings, missing asset files, zero/negative values, corrupt JSON).
- [ ] Error handling uses specific exceptions or explicit `Boolean` + `MsgErro` contracts.

## Security & Privacy
- [ ] No hardcoded API keys, tokens, credentials, or secrets committed.
- [ ] `.firebaserc`, `firebase-applet-config.json`, `firestore.rules`, and `docs_local/` stay untracked.
- [ ] Master-only/spoiler data is never shown on player-facing screens (except explicit **Modo Dev**).
- [ ] No sensitive data dumped into logs or commit messages.

## Memory & Resources
- [ ] Every unowned `.Create` has an immediate `try..finally Free`.
- [ ] `Destroy` overrides free owned fields before `inherited Destroy`.
- [ ] `Assigned()` checked before dereferencing nullable objects.
- [ ] Offscreen `TBitmap` / `TPicture` / GDI/DC calls (`SaveDC`/`RestoreDC`) are always balanced.

## Persistence & Compatibility
- [ ] Save format (`.rpg`) remains backward compatible with legacy v1 saves (`schemaVersion` explicit).
- [ ] `dados/balanceamento.json` overrides never mutate `upersonagens_data.pas`.
- [ ] Missing image/document assets show a placeholder instead of deleting data.
- [ ] Writes are atomic (`.tmp` + rename) where appropriate.

## Portability & Style
- [ ] Compiles cleanly under **FPC 3.2.2 / Lazarus 3.0** and respects **Win32 + Linux/GTK2** compatibility.
- [ ] No Delphi-only units/patterns (`FireDAC`, `DUnitX`, `VCL`-only APIs, anonymous methods).
- [ ] No new `with` statements or large business logic blocks inside `OnClick`.
- [ ] No binaries (`rpg`, `tests/test_ucore`) staged in Git.

## Verification
- [ ] `lazbuild rpg.lpi && lazbuild tests/test_ucore.lpi && ./tests/test_ucore` passes with `Failures: 0`.
- [ ] New persistence/domain logic has roundtrip assertions in `tests/test_ucore.lpr`.

## Severity Labels
- **BLOCKER** — crash, memory leak, data loss, secret exposure, spoiler leak, broken build/tests.
- **SUGGESTION** — extract long method, simplify nesting, add missing edge-case test.
- **NIT** — naming clarity, minor cleanup.
