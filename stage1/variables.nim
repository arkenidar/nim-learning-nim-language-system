# Stage 1 — Variables and basic types
#
# Run with: nim c -r variables.nim

# --- The three ways to bind a value -------------------------------------
# `let`  : immutable (cannot be reassigned). Prefer this by default.
# `var`  : mutable (can be reassigned).
# `const`: a compile-time constant.

let name = "Nim"       # immutable
var counter = 0        # mutable
const Pi = 3.14159     # compile-time constant

# --- Type inference vs. explicit annotation ------------------------------
let inferred = 42          # inferred as int
let greeting = "hello"     # inferred as string

let explicit: int = 42     # explicit type annotation

# --- Basic scalar types ---------------------------------------------------
let anInt: int = 42
let aFloat: float = 3.14
let aString: string = "text"
let aBool: bool = true
let aChar: char = 'A'      # single quotes for char, double for string

# `int` is 64-bit on a 64-bit platform. Sized variants exist:
let aByte: int8 = 8
let aWord: uint32 = 32     # unsigned 32-bit

# --- echo can print several values, joined by a space ---------------------
echo "name: ", name, ", counter: ", counter

# --- Immutability: `let` cannot be reassigned -----------------------------
# Uncomment the next line to see the compile error:
# name = "other"   # Error: 'name' cannot be assigned to

# `var` can be reassigned freely.
counter = 100

when isMainModule:
  echo "Pi = ", Pi
  echo "counter now = ", counter
