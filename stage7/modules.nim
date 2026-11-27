# Stage 7 — Modules
#
# Run with: nim c -r modules.nim

# `import` brings another module's symbols into scope. Local modules are
# imported by filename (mymath.nim -> `mymath`); stdlib modules use `std/`.
import mymath                # local module in this directory
import std/strutils          # standard library module

echo add(2, 3)               # 5    (from mymath)
echo square(9)               # 81   (from mymath)
echo Version                 # 1.0  (exported const from mymath)

# A non-exported symbol (no `*`) is NOT accessible from other modules:
# echo helper(10)            # Error: undeclared identifier 'helper'

echo "  hi  ".strip()        # from std/strutils

# --- `import ... as` (alias) ---------------------------------------------
import std/strutils as su
echo su.toUpper("abc")       # ABC

# --- Import only specific symbols ----------------------------------------
from std/math import sqrt
echo sqrt(16.0)              # 4.0
