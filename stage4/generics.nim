# Stage 4 — Generics
#
# Run with: nim c -r generics.nim

# --- Generic proc ---------------------------------------------------------
# `[T]` declares a type parameter. The proc works for any type T that
# supports the operations it uses. Type arguments are inferred at call sites,
# so you don't need to write them explicitly.
proc echoTwice[T](x: T) =
  echo x
  echo x

echoTwice(42)                          # T = int
echoTwice("hello")                     # T = string

# --- Generic proc with a return type --------------------------------------
func first[T](a, b: T): T =
  a

echo first(1, 2)                       # 1
echo first("x", "y")                   # x

# --- A generic that uses `$` (convert to string) --------------------------
func describe[T](x: T): string =
  "value is " & $x

echo describe(3.14)                    # value is 3.14
echo describe(true)                    # value is true

# --- Generic type ---------------------------------------------------------
# A container type parameterized over T:
type
  Box[T] = object
    value: T

var intBox = Box[int](value: 42)
var strBox = Box[string](value: "hi")

echo intBox.value                      # 42
echo strBox.value                      # hi

# --- Type constraints ------------------------------------------------------
# Constrain T to a type class. `SomeNumber` matches int, float, etc. (types
# that support arithmetic):
func doubleIt[T: SomeNumber](x: T): T =
  x + x

echo doubleIt(21)                      # 42   (int)
echo doubleIt(1.5)                     # 3.0  (float)

# `SomeInteger` matches integer types only (supports `div`):
func half[T: SomeInteger](x: T): T =
  x div 2

echo half(10)                          # 5
