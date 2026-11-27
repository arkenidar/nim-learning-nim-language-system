# Stage 8 — Macros (compile-time AST manipulation)
#
# Run with: nim c -r macros.nim

import std/macros

# A `macro` receives the *syntax tree* (AST) of its arguments and produces
# new syntax. It runs at compile time, so it can inspect and transform code.

# `logExpr` rewrites `logExpr(x)` into `echo "x = ", x`:
macro logExpr(arg: untyped): untyped =
  let name = arg.repr             # source text of the argument, e.g. "x"
  result = quote do:
    echo `name`, " = ", `arg`     # `name` and `arg` are spliced into the AST

let x = 40 + 2
logExpr(x)                        # prints: x = 42

# --- Compile-time evaluation with `static` --------------------------------
# A `static:` block runs at compile time; its result is baked into the binary.
const total = static:
  var sum = 0
  for i in 1..100:
    sum += i
  sum

echo total                        # 5050 (computed at compile time)
