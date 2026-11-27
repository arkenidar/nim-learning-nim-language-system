# Stage 8 — Templates (code substitution)
#
# Run with: nim c -r templates.nim

# A `template` is pasted directly into the call site and re-type-checked
# there (unlike a `proc`, which is a normal function call). Use `untyped`
# parameters to accept arbitrary code — even whole statements.

# --- Repeating a block of code -------------------------------------------
template twice(body: untyped) =
  body
  body

var count = 0
twice:
  count += 1
echo count                     # 2

# --- A template is pasted into the caller's scope -------------------------
# Because the body is substituted in place, it can read and write the
# caller's variables directly (a proc cannot do this):
var total = 0
template addTo(x: int) =
  total += x                   # `total` is the caller's variable

addTo(5)
addTo(3)
echo total                     # 8

# --- A template as an expression helper ----------------------------------
# Arguments are substituted as a whole, so `square(2 + 3)` is safe:
template square(x: untyped): untyped =
  x * x

echo square(5)                 # 25
echo square(2 + 3)             # 25
