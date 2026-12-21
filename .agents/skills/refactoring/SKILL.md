---
name: refactoring
description: Safe refactoring techniques for Object Pascal (Lazarus/FPC): Extract Method, Extract Class, Guard Clauses, Replace Magic Numbers, Remove With, Extract Interface, keeping observable behavior unchanged.
---

# Object Pascal Refactoring (Lazarus / FPC)

Refactoring changes **structure**, never **observable behavior**. Check or add tests in `tests/test_ucore.lpr` before refactoring logic.

## Core Principles
- Make one small structural change at a time.
- Run `lazbuild rpg.lpi && lazbuild tests/test_ucore.lpi && ./tests/test_ucore` after each step.
- Do not mix bug fixes, new features, or unrelated `uprincipal.lfm` edits into a refactoring commit.

## Key Techniques (FPC 3.2.2 Compatible)

1. **Extract Method** — break long methods (> ~25–30 lines or multi-step blocks with section comments) into well-named helpers.
2. **Extract Class / Unit** — split unrelated responsibilities out of a monolithic form (`uprincipal.pas`) into dedicated units (following existing patterns like `ubalanceamento.pas`, `utemas_personagem.pas`, `uretrato_ui.pas`).
3. **Guard Clauses** — replace nested `if ... then if ... then` with early `Exit` / validation checks.
4. **Replace Magic Numbers** — move repeated layout/rule literals into named `const` values.
5. **Remove `with`** — replace `with Obj do` with explicit references when touching code so field/variable shadowing bugs are impossible.
6. **Introduce Parameter Object / Record** — group long parameter lists into a `record` or class.
7. **Replace Conditional with Lookup / Polymorphism** — simplify large `case`/`if-else` chains when adding variants is common.
8. **Extract Interface (when useful)** — depend on an interface/abstraction to decouple persistence or cloud code from UI.

## FPC Notes (vs Delphi)
- Use `Result := Result + X;` (not `+=`, unless `{$coperators on}`).
- Use `Length(S)` (not Delphi string helper `S.Length`).
- Use `SysUtils`/`Classes`/`fpjson` (no FireDAC, VCL-only helpers, or anonymous methods).
- Register any new `.pas` unit in both `rpg.lpi` and `tests/test_ucore.lpi` if tested.
