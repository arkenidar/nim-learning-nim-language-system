# The Nim Manual — A Progressive Reference

A written companion to the lesson files in `stage1/`–`stage9/`. Each section
summarizes the concepts with short snippets; run the matching lesson files to
see full, working examples.

Run any example from the repo root (a root-level `nim.cfg` writes binaries to
`bin/`):

```sh
nim c -r stage1/hello.nim
```

## Table of contents
1. [Basics](#1-basics-stage1) — compiling, `let`/`var`/`const`, types, strings
2. [Control flow](#2-control-flow-stage2) — `if`/`case`, loops
3. [Data structures](#3-data-structures-stage3) — tuples, arrays/seqs, enums/sets, objects, tables
4. [Functions & procedures](#4-functions--procedures-stage4) — `proc`/`func`, returns, generics
5. [Type system](#5-type-system-stage5) — aliases/`distinct`, inheritance, case objects
6. [Memory & references](#6-memory--references-stage6) — value/ref, `var` params, `ptr`/`addr`
7. [Modules & error handling](#7-modules--error-handling-stage7) — `import`/`export`, exceptions, `Option`/`Result`
8. [Metaprogramming](#8-metaprogramming-stage8) — templates, macros, `static`
9. [Practical & async](#9-practical--async-stage9) — files, args, `async`/`await`

---

## 1. Basics (`stage1/`)

### Compiling and running
- `nim c file.nim` — compile to a native binary.
- `nim c -r file.nim` — compile **and run**.
- `when isMainModule:` — body runs only when this file is the main module
  (compiled directly), not when it is imported elsewhere.

### Variables: `let`, `var`, `const`
| Keyword  | Meaning                          |
|----------|----------------------------------|
| `let`    | immutable binding (prefer this)  |
| `var`    | mutable binding                  |
| `const`  | compile-time constant            |

```nim
let name = "Nim"      # immutable — cannot be reassigned
var count = 0         # mutable
const Pi = 3.14159    # evaluated at compile time
```

### Basic types
`int`, `float`, `string`, `bool`, `char`, plus sized integers
(`int8`, `uint32`, …). Types are inferred, but can be annotated:

```nim
let inferred = 42          # int
let explicit: int = 42     # explicit annotation
```

### Strings
- Concatenate with `&`.
- Convert any value to a string with `$` (e.g. `$42` → `"42"`).
- Interpolate with `fmt"..."` from `std/strformat`.
- Helpers live in `std/strutils`: `strip`, `toUpper`, `split`, `repeat`, …

```nim
import std/strformat
let a = "Hello"; let b = "World"
echo a & " " & b        # Hello World
echo fmt"{a} {b}"       # Hello World
```

---

## 2. Control flow (`stage2/`)

### `if` / `elif` / `else`
`if` is an **expression** — it returns a value, so it works like a ternary:

```nim
let label = if x > 5: "big" else: "small"
```

### `case` / `of`
```nim
case grade
of 'A': echo "Excellent"
of 'B': echo "Good"
else:   echo "Needs work"
```
Ranges are supported: `of 60..79:`, `of 80..100:`.

### Loops
```nim
for i in 1..5:      # inclusive
  echo i
for i in 0..<3:     # exclusive upper bound
  echo i
for i in countdown(5, 1): echo i
while cond:
  ...
```
`break` exits a loop; `continue` skips to the next iteration.

---

## 3. Data structures (`stage3/`)

### Tuples
A fixed-size group of values (possibly of different types); a **value type**
(copied on assignment).

- Unnamed — accessed by index: `(3, 4)`, `t[0]`.
- Named — accessed by name: `(name: "Bob", age: 25)`, `t.name`.
- Declared type: `type Person = tuple[name: string, age: int]`.

Construct with a **tuple literal** — `Person(name: "Bob", age: 25)` does *not*
work (that object syntax is only for `object`):

```nim
var p: Person = (name: "Bob", age: 25)
```

Key features:
- Multiple return values: `proc f(): tuple[q, r: int]`.
- Destructuring: `let (lo, hi) = f()`, with `_` to ignore a field.
- Structural equality: `(1, 2) == (x: 1, y: 2)` is `true` (field names don't
  matter, only types and order).
- Iterate fields: `fieldPairs(t)` → `(name, value)`; `fields(t)` → values only.

### Arrays vs sequences
| | `array[N, T]` | `seq[T]` |
|---|---|---|
| Length | fixed, compile-time | dynamic |
| Literal | `[1, 2, 3]` | `@[1, 2, 3]` |
| Semantics | value type | grows via `add` |

```nim
let arr: array[3, int] = [1, 2, 3]
var s: seq[int] = @[1, 2, 3]
s.add(4)
```

- `del(i)` is O(1) but does **not** preserve order (it moves the last element
  into the slot). For order-preserving removal, slice: `s = s[1..^1]`.
- Slicing: `s[0..1]`, `s[1..^1]` (`^1` = last), `s[^1]`.
- `newSeq[T](n)` preallocates `n` default values.

### Enums & sets
```nim
type Color = enum red, green, blue
echo ord(red)        # 0
echo Color(2)        # blue
```
```nim
type Features = enum fRead, fWrite, fExecute
let rw = {fRead, fWrite}
echo fRead in rw     # true
echo rw.card         # 2
echo rw * {fWrite}   # intersection: {fWrite}
```

### Objects
- `object` — value type (assignment copies).
- `ref object` — heap-allocated, reference semantics; default is `nil`;
  dereferenced automatically with `.`.
- Default field values: `retries: int = 3`.

### Tables
`Table[K, V]` (unordered), `OrderedTable` (insertion order), `CountTable`
(counts). From `std/tables`:

```nim
var ages = {"alice": 30, "bob": 25}.toTable
ages["carol"] = 40
echo ages.hasKey("bob")          # true
echo ages.getOrDefault("x", -1)  # -1 (no KeyError)
for name, age in ages.pairs: echo name, age
```

---

## 4. Functions & procedures (`stage4/`)

### `proc` vs `func`
- `proc` — general callable; may have side effects.
- `func` — a `proc` with **no side effects** (compiler-enforced): it cannot
  mutate arguments or write to globals. Prefer `func` for pure computations.

```nim
proc bump() =
  counter += 1          # side effect — must be a `proc`

func square(x: int): int =
  x * x                 # pure — can be a `func`
```

### Parameters & defaults
```nim
proc describe(name: string, age: int, city: string = "unknown") =
  echo name, age, city

describe("Alice", 30)              # city -> "unknown"
describe("Bob", 25, "Paris")       # city -> "Paris"
```
Several parameters can share one type: `proc add3(a, b, c: int): int`.

### Return values
- **Implicit result** — the last expression of the body is returned.
- **`result` variable** — auto-declared, typed, and default-initialized; assign
  to it anywhere in the body.
- **Explicit `return`** — exits the proc immediately (early returns).
- **Multiple values** — return a tuple.
- **`discard`** — ignore a non-void result explicitly (avoids the warning).

```nim
proc absValue(x: int): int =
  result = x
  if x < 0: result = -x

func divMod(a, b: int): tuple[q, r: int] =
  (q: a div b, r: a mod b)
```

### Uniform call syntax
`a.f(b)` is sugar for `f(a, b)` — the value before the dot becomes the first
argument, so any proc can be called "method-style".

### Generics
```nim
proc echoTwice[T](x: T) =
  echo x; echo x

echoTwice(42)        # T = int   (inferred)
echoTwice("hello")   # T = string
```
- Generic types: `type Box[T] = object; var b = Box[int](value: 42)`.
- Type constraints restrict `T`: `T: SomeNumber` (numeric), `T: SomeInteger`
  (integer-only).

---

## 5. Type system (`stage5/`)

### Type aliases & `distinct` types
- **Alias** (`type UserId = int`) — a pure synonym; fully interchangeable.
- **`distinct`** (`type Meters = distinct float`) — a brand-new type with the
  same representation, so the compiler rejects mixing it with the base type
  (or other distinct types):

```nim
type
  Meters = distinct float
  Seconds = distinct float
let d = Meters(100.0); let t = Seconds(9.8)
# d + t  →  compile error (good!)
echo float(d) + float(t)   # 109.8 (explicit conversion)
```

Conversions use `TargetType(value)`: `float(x)`, `int8(x)`, `ord(red)`,
`Color(2)`, `$red`. Out-of-range narrowing raises `RangeDefect` (Nim range-
checks by default).

### Inheritance & methods
Inheritance uses `ref object of RootObj`:

```nim
type
  Animal = ref object of RootObj
    name: string
  Dog = ref object of Animal
    barks: bool
```

- **Upcasting**: a `Dog` *is an* `Animal`; store subtypes in `seq[Animal]`.
- **`of`** checks the runtime type: `a of Dog`.
- **`method`** = **dynamic dispatch** (resolved by runtime type); **`proc`** =
  **static dispatch** (resolved by the declared/compile-time type). The base
  method is marked `{.base.}`.

```nim
method speak(a: Animal): string {.base.} = "..."
method speak(d: Dog): string = "Woof! I'm " & d.name

let a: Animal = Dog(name: "Rex", barks: true)
echo a.speak()     # "Woof! I'm Rex"  (method: runtime type)
```

### Case objects (variant types)
One type, several shapes, discriminated by a `kind` field:

```nim
type
  Shape = object
    color: string              # common field
    case kind: ShapeKind
    of skCircle:   radius: float
    of skRectangle: width, height: float
    of skPoint:    discard      # no extra fields
```
Access branch fields safely with `case s.kind` in a proc.

---

## 6. Memory & references (`stage6/`)

- **Value types** (`object`, `tuple`, `array`): assignment copies.
- **Reference types** (`ref object`): heap-allocated; assignment shares.
- **`var` parameters**: pass by reference — the proc mutates the caller's variable.
- **`ptr`/`addr`**: explicit, untraced (C-like) pointers. `addr x` takes an
  address; `p[]` dereferences.

```nim
proc increment(x: var int) = x += 1
var n = 0
increment(n)          # n is now 1

var v = 42
let p = addr v        # p: ptr int
p[] = 100             # v is now 100
```

---

## 7. Modules & error handling (`stage7/`)

### Modules
- `import mod` brings a module's **exported** (`*`-marked) symbols into scope.
- `*` marks a symbol as exported/public; without it, a symbol is private to
  its module and cannot be imported.
- `import mod as alias` — alias a module.
- `from mod import a, b` — import only specific symbols.

```nim
import std/strutils as su
echo su.toUpper("abc")   # ABC
```

### Exceptions
- `raise newException(ValueError, "msg")` throws.
- `try` / `except` / `finally` handle it; a bare `except:` catches everything.
- Custom exceptions: `type MyError = object of CatchableError`.

### Option and Result
- `Option[T]` (from `std/options`): `some(x)` / `none(T)`, `.isSome`, `.get`,
  `.get(default)`.
- `Result[T, E]` is **not** in the stdlib (the `results` Nimble package
  provides it); a hand-rolled variant-object version demonstrates the pattern.

---

## 8. Metaprogramming (`stage8/`)

- **Templates** are code substitution: the body is pasted into the call site
  and re-type-checked there. `untyped` parameters accept arbitrary code. A
  template's body can read/write the **caller's** variables.
- **Macros** manipulate the AST at compile time. `quote do` builds new syntax,
  with `` `x` `` splicing in AST fragments.
- **`static:`** runs code at compile time; the result is baked into the binary.

```nim
template twice(body: untyped) =
  body
  body

macro logExpr(arg: untyped): untyped =
  let name = arg.repr
  result = quote do:
    echo `name`, " = ", `arg`
```

---

## 9. Practical & async (`stage9/`)

### Files & command-line arguments
- `readFile`, `writeFile`, `lines` (in `system`); `fileExists`, `removeFile`
  (in `std/os`).
- `paramStr(0)` is the program path; `commandLineParams()` returns the arguments.

### Async
- `{.async.}` procs return a `Future`; `await` suspends; `waitFor` blocks.
- Multiple futures run cooperatively — their `await`s overlap in time.

```nim
proc main() {.async.} =
  let a = slowWork("Alice", 200)
  let b = slowWork("Bob", 500)
  echo await a
  echo await b

waitFor main()
```

## Official resources
- Nim Tutorial (Part 1): <https://nim-lang.org/docs/tut1.html>
- Nim Tutorial (Part 2): <https://nim-lang.org/docs/tut2.html>
- Nim Manual (language reference): <https://nim-lang.org/manual.html>
- Nim by Example: <https://nim-by-example.github.io/>

