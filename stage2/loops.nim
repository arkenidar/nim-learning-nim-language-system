# Stage 2 — Loops
#
# Run with: nim c -r loops.nim

# --- `for` over an inclusive range with `..` ------------------------------
for i in 1..5:
  echo i                      # 1 2 3 4 5

# --- `countup` is the explicit form (`..` is shorthand for it) ------------
for i in countup(1, 5):
  echo "countup: ", i

# --- `countdown` ----------------------------------------------------------
for i in countdown(5, 1):
  echo "countdown: ", i

# --- step size (third argument) -------------------------------------------
for i in countup(0, 10, 2):   # 0, 2, 4, 6, 8, 10
  echo "step: ", i

# --- `for` over a sequence/array ------------------------------------------
let fruits = @["apple", "banana", "cherry"]
for fruit in fruits:
  echo fruit

# --- `while` loop ---------------------------------------------------------
var count = 0
while count < 3:
  echo "count: ", count
  count += 1

# --- `break` exits, `continue` skips to the next iteration -----------------
for i in 1..10:
  if i == 5:
    continue                 # skip 5
  if i == 8:
    break                    # stop at 8
  echo "i: ", i              # 1 2 3 4 6 7

# --- `..<` is an exclusive upper bound (handy for index loops) -------------
for i in 0..<3:
  echo "index: ", i          # 0 1 2
