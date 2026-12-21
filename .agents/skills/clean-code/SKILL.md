---
name: clean-code
description: Pragmatic clean code standards for Lazarus/Free Pascal (Object Pascal) — concise, direct, no over-engineering.
---

# Clean Code (Lazarus / FPC)

> Be **concise, direct, and solution-focused**. Keep compatibility with **FPC 3.2.2 (`{$mode objfpc}{$H+}`)** and **Win32 + Linux/GTK2**.

## Fundamental Principles

| Principle | Rule |
|-----------|-------|
| **SRP** | A function/class does ONE thing |
| **DRY** | Don't repeat code — extract and reuse |
| **KISS** | Simplest solution that works |
| **YAGNI** | Don't build what wasn't asked for |
| **Boy Scout** | Leave touched code cleaner than you found it (without unrelated refactors) |

## Naming Rules (Object Pascal)

| Element | Convention |
|----------|-----------|
| **Variables** | Reveal intent: `LItemCount` not `N` |
| **Methods** | Verb + noun: `CarregarFicha` / `GetItemById` |
| **Booleans** | Question form: `IsActive`, `HasPermission`, `TemCondicao` |
| **Constants** | `SCREAMING_SNAKE`: `MAX_RETRY_COUNT` |
| **Fields** | Prefix `F`: `FCatalogoMesa` |
| **Parameters** | Prefix `A` (in new code when clear) |
| **Local vars** | Prefix `L` (optional when following repo style) |

> Match the language/style of the unit you are editing (this repo uses Portuguese domain names).

## Method & Structure Rules

- **Short & focused:** aim for small methods with one level of abstraction.
- **Few arguments:** prefer 0–3 parameters; group related data into a record/object when growing.
- **Guard clauses over deep nesting:** handle `nil`, empty strings, and invalid states first with `Exit` or a specific exception.
- **No business logic in UI event handlers:** delegate from `OnClick` / `OnPaint` to domain/service methods (`ucore`, `ubalanceamento`, `upersonagens_catalogo`, etc.).

```pascal
// Good — guard clauses (FPC/Lazarus compatible)
procedure ProcessarItem(AItem: TItem);
begin
  if not Assigned(AItem) then
    raise Exception.Create('Item não pode ser nil');
  if Trim(AItem.Nome) = '' then
    raise Exception.Create('Item precisa de nome');

  // Main logic without nesting
end;
```

## Anti-Patterns (Avoid in New Code)

| Avoid | Prefer |
|-------|--------|
| Commenting obvious lines | Self-explanatory names |
| Magic numbers | Named constants |
| `with` statement | Explicit object references |
| Global mutable state | Class fields / injected collaborators |
| Empty `except end;` | Specific exceptions or explicit error return |
| Logic inside `OnClick` | Delegate to domain/unit method |
| Creating objects without `try..finally` | `Create` → immediate `try..finally Free` |

## Before Editing & Self-Check

- Check which units use what you are changing (`uprincipal.pas`, `tests/test_ucore.lpr`, etc.).
- Update dependent `.lpi` files if you add a new `.pas` unit.
- Before finishing: goal met, compiles cleanly with `lazbuild`, tests pass, no leaks introduced.
