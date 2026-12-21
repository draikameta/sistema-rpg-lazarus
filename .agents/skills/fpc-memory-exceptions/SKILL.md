---
name: fpc-memory-exceptions
description: Safe memory management, leak prevention (try..finally, Ownership), and defensive exception handling for Lazarus/Free Pascal (adapted from delphi-memory-exceptions).
---

# Memory & Exceptions Management (Lazarus / FPC)

Free Pascal has **manual memory management** for class instances (unless managed via `TComponent` ownership or `TInterfacedObject` interfaces). Always ensure every allocated object is freed on both normal and exception paths.

## Memory Management Rules

### 1. Gold Standard: `try..finally` Immediately After `Create`
Every instance created without an owner (`Owner = nil`) needs `try..finally` on the **very next line**:

```pascal
var
  LList: TStringList;
begin
  LList := TStringList.Create;
  try
    LList.Add('Item 1');
    // ...
  finally
    LList.Free;
  end;
end;
```

Never put code that can raise between `Create` and `try`.

### 2. Multiple Temporary Objects
For chained allocations, nest `try..finally` (or initialize all to `nil` and free in reverse order in one `finally`).

```pascal
var
  LStream: TMemoryStream;
  LParser: TJSONParser;
begin
  LStream := TMemoryStream.Create;
  try
    LParser := TJSONParser.Create(LStream, [joUTF8]);
    try
      // Use both
    finally
      LParser.Free;
    end;
  finally
    LStream.Free;
  end;
end;
```

### 3. Ownership & Containers
- Visual/LCL components created with `TButton.Create(Self)` are freed by `Self`.
- Use `TObjectList` / `TFPGObjectList` with `FreeObjects = True` when the list owns its items.
- Never pass an inline `TMyObj.Create` into a method unless that method is guaranteed to take ownership and free it.
- In functions that return a newly created object, wrap initialization in `try..except Result.Free; raise; end;`.

### 4. Interfaces (Optional Reference Counting)
For services/helpers derived from `TInterfacedObject`, declaring the local variable as an interface (`IInterface`) gives automatic reference-counted cleanup in FPC.

## Exception Handling Rules

### 1. Specific Exceptions, Never Swallow Silently
Catch only exceptions you can actually recover from (e.g., `EFOpenError`, `EInOutError`, `EJSONParser`, `ESocketError`) — never leave an empty `except end;` that hides crashes like `EAccessViolation`.

```pascal
try
  LData := LParser.Parse;
except
  on E: EJSONParser do
  begin
    MsgErro := 'JSON inválido: ' + E.Message;
    Exit(False);
  end;
end;
```

### 2. Rethrow With Original Context
When logging or cleaning up without swallowing an error, use bare `raise;`:

```pascal
try
  SaveAtomic(ArqPath, Conteudo);
except
  on E: Exception do
  begin
    MsgErro := E.Message;
    raise;
  end;
end;
```

## Quick Checklist
- Every unowned `.Create` has a matching `.Free` inside `try..finally`.
- `Destroy` overrides free owned fields (`FreeAndNil` or `.Free`) before `inherited Destroy`.
- Atomic file writes (`.tmp` + rename) keep old saves intact on failure.
- In FPC/Lazarus debug builds, `-gh` (`heaptrc`) can be used to verify zero leaks.
