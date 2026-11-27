# Stage 4 — Return values
#
# Run with: nim c -r returns.nim

# --- Implicit result (the last expression) --------------------------------
func double(x: int): int =
  x * 2                                # returned implicitly

echo double(21)                        # 42

# --- The `result` variable ------------------------------------------------
# Every proc that returns a value has an implicit `result` variable of the
# return type, initialized to its default value. Assign to it anywhere in the
# body; its final value is what gets returned.
proc absValue(x: int): int =
  result = x
  if x < 0:
    result = -x

echo absValue(-5)                      # 5
echo absValue(5)                       # 5

# --- Explicit `return` -----------------------------------------------------
# `return` exits the proc immediately — useful for early exits.
proc findSign(n: int): string =
  if n > 0:
    return "positive"
  if n < 0:
    return "negative"
  "zero"                               # reached only when n == 0

echo findSign(10)                      # positive
echo findSign(-3)                      # negative
echo findSign(0)                       # zero

# --- Multiple return values via a tuple -----------------------------------
# Return several values at once by returning a tuple (see tuples.nim).
func divMod(a, b: int): tuple[q, r: int] =
  (q: a div b, r: a mod b)

let (quotient, remainder) = divMod(17, 5)
echo "quotient=", quotient, " remainder=", remainder   # 3, 2

# --- Ignoring a return value with `discard` --------------------------------
# Nim warns when you ignore a non-void result. Use `discard` to say
# "I meant to ignore this".
proc important(): int = 42

discard important()                    # explicit ignore (no warning)
