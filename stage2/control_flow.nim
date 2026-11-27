# Stage 2 — Control flow
#
# Run with: nim c -r control_flow.nim

# --- if / elif / else -----------------------------------------------------
let x = 10
if x > 10:
  echo "x is greater than 10"
elif x == 10:
  echo "x equals 10"
else:
  echo "x is less than 10"

# --- `if` is an expression (returns a value), like a ternary --------------
let label = if x > 5: "big" else: "small"
echo "label: ", label

# --- case / of ------------------------------------------------------------
let grade = 'B'
case grade
of 'A':
  echo "Excellent"
of 'B':
  echo "Good"
of 'C':
  echo "Fair"
else:
  echo "Needs work"

# case with ranges:
let score = 85
case score
of 0..59: echo "Fail"
of 60..79: echo "Pass"
of 80..100: echo "Distinction"
else: echo "Invalid score"

# --- Boolean logic: and / or / not ----------------------------------------
let a = true
let b = false
echo a and b    # false
echo a or b     # true
echo not a      # false
