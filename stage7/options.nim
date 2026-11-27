# Stage 7 — Option[T] and the Result pattern
#
# Run with: nim c -r options.nim

import std/options

# --- Option[T]: a value that may be absent --------------------------------
# `some(x)` wraps a value; `none(T)` means "no value". This is safer than
# returning a sentinel like -1 or "" to mean "not found".
proc findEven(nums: seq[int]): Option[int] =
  for n in nums:
    if n mod 2 == 0:
      return some(n)
  none(int)

let nums = @[1, 3, 5, 8, 9]
let found = findEven(nums)

if found.isSome:
  echo "found even: ", found.get        # 8
else:
  echo "no even number"

# `get` with a fallback when the option is `none`:
echo findEven(@[1, 3, 5]).get(-1)       # -1 (fallback)

# --- The Result pattern (error as a value) --------------------------------
# Unlike exceptions, a Result carries either a value OR an error as a normal
# return value you must handle explicitly. Nim's stdlib does not ship a
# Result type (the popular `results` Nimble package provides one), so here is
# a small hand-rolled version using a variant object (see case_objects.nim).

type
  Result[T, E] = object
    case success: bool
    of true:
      value: T
    of false:
      error: E

proc ok[T, E](v: T): Result[T, E] =
  Result[T, E](success: true, value: v)

proc err[T, E](e: E): Result[T, E] =
  Result[T, E](success: false, error: e)

proc safeDivide(a, b: float): Result[float, string] =
  if b == 0.0:
    err[float, string]("division by zero")
  else:
    ok[float, string](a / b)

let good = safeDivide(10.0, 2.0)
if good.success:
  echo "result: ", good.value            # 5.0
else:
  echo "error: ", good.error

let bad = safeDivide(1.0, 0.0)
echo bad.success                         # false
echo bad.error                           # "division by zero"
