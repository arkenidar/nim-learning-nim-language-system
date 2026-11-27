# Stage 4 — Procedures (`proc`) and functions (`func`)
#
# Run with: nim c -r procs.nim

# --- `proc`: the general callable -----------------------------------------
# A `proc` may have side effects and may return a value. The return type is
# written after the parameters. The last expression of the body is returned
# implicitly (no `return` keyword needed).
proc greet(name: string): string =
  "Hello, " & name

echo greet("Nim")                      # Hello, Nim

# A `proc` with no return type returns `void` (like returning "nothing"):
proc sayHi() =
  echo "Hi!"

sayHi()

# --- Parameters: typed, with defaults -------------------------------------
proc describe(name: string, age: int, city: string = "unknown") =
  echo name, " is ", age, " and lives in ", city

describe("Alice", 30)                  # city -> default value
describe("Bob", 25, "Paris")           # city -> explicit value

# Several parameters can share one type annotation:
proc add3(a, b, c: int): int =
  a + b + c

echo add3(1, 2, 3)                     # 6

# --- `func`: a proc with NO side effects ----------------------------------
# `func` is `proc` plus a compiler-enforced guarantee that it does not mutate
# its arguments or write to globals. Use it for pure computations.
func square(x: int): int =
  x * x

echo square(9)                         # 81

# --- A `proc` (not `func`) that does have a side effect -------------------
var counter = 0
proc bump() =
  counter += 1                         # side effect: mutates a global

bump()
bump()
echo counter                           # 2

# --- Uniform call syntax ---------------------------------------------------
# `a.f(b)` is sugar for `f(a, b)`: the value before the dot becomes the first
# argument. This lets you write "method-style" calls for any proc.
func add(a, b: int): int = a + b

echo add(2, 3)                         # 5 (normal call)
echo 2.add(3)                          # 5 (method-style call)
