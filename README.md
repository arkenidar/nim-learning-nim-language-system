# Learning Nim — progressively, with guided examples

Self-contained, heavily-commented example files for learning the [Nim](https://nim-lang.org/) language (Nim 2.4), grouped by stage.

See [`manual.md`](manual.md) for a consolidated written reference covering all
the concepts taught here.

## Layout

```
stage1/   First contact        (basics, types, strings)
stage2/   Control flow         (conditionals, loops)
stage3/   Data structures      (tuples, arrays/seqs, enums/sets, objects, tables)
stage4/   Functions & procs    (proc/func, returns, generics)
stage5/   Type system depth    (aliases/distinct, inheritance, case objects)
stage6/   Memory & references  (value/ref, var params, ptr/addr)
stage7/   Modules & errors     (import/export, exceptions, Option/Result)
stage8/   Metaprogramming      (templates, macros)
stage9/   Practical & async    (files, args, async/await)
```

A root-level `nim.cfg` sets `--outdir:bin`, so compiled binaries go to `bin/`
instead of cluttering the source directories.

Each file runs on its own. Run examples **from the repo root**:

```sh
nim c -r stage1/hello.nim   # binary is written to bin/hello
```

Or use **Nimble** (Nim's build system) to run everything at once:

```sh
nimble all                       # compile & run every lesson
nimble checkall                  # compile-only check of all files
nimble c -r stage1/hello.nim     # build & run a single lesson
nimble cleanbin                  # remove bin/
nimble tasks                     # list available tasks
```

A `Makefile` is also provided as a fallback:

```sh
make all                    # compile & run every lesson
make check                  # compile-only check of all files
make run FILE=stage1/hello.nim
make clean                  # remove bin/
```

## Progress checklist

### Stage 1 — First contact (`stage1/`)
- [x] `hello.nim` — compile/run, `echo`, comments, `when isMainModule`
- [x] `variables.nim` — `let`/`var`/`const`, basic types, inference
- [x] `strings.nim` — `&`, `$`, `fmt`, `strutils`

### Stage 2 — Control flow (`stage2/`)
- [x] `control_flow.nim` — `if`/`elif`/`else`, `case`, `if` as expression
- [x] `loops.nim` — `for`/`while`, ranges, `break`/`continue`

### Stage 3 — Data structures (`stage3/`)
- [x] `tuples.nim` — named/unnamed tuples, tuple types, multiple returns, destructuring, equality, `fields`/`fieldPairs`
- [x] `arrays_sequences.nim` — `array` vs `seq`, slicing, `newSeq`
- [x] `enums_sets.nim` — `enum`, `set`, set operations
- [x] `objects.nim` — `object`, value vs `ref object` (reference) semantics
- [x] `collections.nim` — `Table`, `OrderedTable`, `CountTable`

### Stage 4 — Functions & procedures (`stage4/`)
- [x] `procs.nim` — `proc`/`func`, parameters, defaults, uniform call syntax
- [x] `returns.nim` — implicit result, `result`, `return`, multiple returns, `discard`
- [x] `generics.nim` — generic procs/types, type constraints

### Stage 5 — Type system depth (`stage5/`)
- [x] `type_aliases.nim` — type aliases, `distinct` types, conversions
- [x] `inheritance.nim` — `ref object` inheritance, `method` (dynamic dispatch), `of`
- [x] `case_objects.nim` — variant/case objects (tagged unions)

### Stage 6 — Memory & references (`stage6/`)
- [x] `refs_pointers.nim` — value vs reference, `var` params, `ptr`/`addr`

### Stage 7 — Modules & error handling (`stage7/`)
- [x] `modules.nim` (+ `mymath.nim`) — `import`, `*` export marker, `as`, `from` import
- [x] `errors.nim` — exceptions: `try`/`except`/`finally`, `raise`, custom exceptions
- [x] `options.nim` — `Option[T]`, hand-rolled `Result[T, E]`

### Stage 8 — Metaprogramming (`stage8/`)
- [x] `templates.nim` — code substitution, `untyped`, caller-scope access
- [x] `macros.nim` — AST manipulation (`quote do`), `static` compile-time eval

### Stage 9 — Practical & async (`stage9/`)
- [x] `files.nim` — file I/O, command-line arguments
- [x] `async.nim` — `async`/`await`, futures

All stages (1–9) are complete. 🎉

## Official resources
- Nim Tutorial (Part 1): https://nim-lang.org/docs/tut1.html
- Nim Tutorial (Part 2): https://nim-lang.org/docs/tut2.html
- Nim Manual (reference): https://nim-lang.org/manual.html
- Nim by Example: https://nim-by-example.github.io/
