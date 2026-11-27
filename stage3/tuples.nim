# Stage 3 — Tuples
#
# Run with: nim c -r tuples.nim

# --- What is a tuple? -----------------------------------------------------
# A tuple groups a fixed number of values (possibly of different types) into
# a single value. All fields are known at compile time. A tuple is a VALUE
# type: assigning one copies all of its fields.

# --- Named vs unnamed tuples ----------------------------------------------
# An UNNAMED tuple is accessed by position (index):
let point2d = (3, 4)          # inferred type: tuple[int, int]
echo point2d[0]               # 3
echo point2d[1]               # 4

# A NAMED tuple gives each field a name for clearer access:
let bob = (name: "Bob", age: 25)
echo bob.name                 # Bob
echo bob.age                  # 25

# Named tuples can still be accessed by index:
echo bob[0]                   # Bob

# --- Declaring a named tuple type -----------------------------------------
type
  Person = tuple[name: string, age: int]
  Point = tuple[x, y: int]    # both fields share type int

# Build one with a tuple literal. Note: `Person(name: "Charlie", age: 40)`
# does NOT work for tuples — that object-constructor syntax is only for
# `object`, not `tuple`.
var p: Person = (name: "Charlie", age: 40)
echo p.name, " is ", p.age, " years old."

# Fields are assignable individually too:
p.age = 41
echo p

# --- Value semantics: assignment copies -----------------------------------
var original = (count: 1, label: "one")
var copy = original          # an independent copy
copy.count = 99
echo original.count          # 1 (unchanged)
echo copy.count              # 99

# --- Multiple return values (the classic tuple use case) ------------------
# A proc can return several values at once by returning a tuple. The last
# expression of a proc body is its result (no `return` keyword needed).
proc minMax(a, b: int): tuple[lo, hi: int] =
  if a < b:
    (lo: a, hi: b)
  else:
    (lo: b, hi: a)

let bounds = minMax(5, 2)
echo bounds.lo, " .. ", bounds.hi    # 2 .. 5

# --- Destructuring ---------------------------------------------------------
# Unpack a tuple into separate variables:
let (lo, hi) = minMax(10, 20)
echo "lo=", lo, " hi=", hi

# Use `_` to ignore a field you don't need:
let (_, upper) = minMax(7, 3)
echo "upper=", upper

# --- Comparing tuples ------------------------------------------------------
# Tuples compare field-by-field (structural equality):
echo (1, "a") == (1, "a")     # true
echo (1, "a") == (1, "b")     # false

# Named and unnamed tuples with the same field types (in the same order)
# compare equal:
echo (1, 2) == (x: 1, y: 2)   # true

# --- Iterating over fields -------------------------------------------------
let item = (id: 7, name: "widget", price: 9.99)

# `fieldPairs` yields (name, value) for each named field:
for key, value in fieldPairs(item):
  echo key, " = ", value

# `fields` yields just the values, in declaration order:
for value in fields(item):
  echo "value: ", value

# --- Tuples vs objects -----------------------------------------------------
# Tuples are lightweight, anonymous, and structurally-typed: two tuples with
# the same field types are the same type regardless of field names. Use them
# for quick data bundling and multiple return values. For "real" types with
# methods, inheritance, and reference semantics, use `object` / `ref object`
# (see objects.nim).
