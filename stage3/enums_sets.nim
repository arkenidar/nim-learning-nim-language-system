# Stage 3 — Enums and Sets
#
# Run with: nim c -r enums_sets.nim

type
  # An enum is a type with a fixed set of named values.
  Color = enum
    red, green, blue

  # Enum with explicit ordinal (integer) values:
  Direction = enum
    north = 1, east, south, west   # east=2, south=3, west=4

# --- Using enums ----------------------------------------------------------
let c: Color = red
echo c              # red
echo c.ord          # 0 (ordinal/int value)

# Convert an ordinal back to an enum value:
let c2 = Color(2)   # blue
echo c2

# Iterate over all enum values:
for col in Color:
  echo col          # red green blue

# --- Sets (of enum values, backed by a bitfield) --------------------------
type Features = enum
  fRead, fWrite, fExecute

# Build a set by adding elements:
var perms: set[Features] = {}
perms.incl(fRead)
perms.incl(fWrite)
echo perms          # {fRead, fWrite}

# Or build with a set literal:
let readWrite = {fRead, fWrite}

# Membership with `in`:
echo fRead in readWrite       # true
echo fExecute in readWrite    # false

# --- Set operations -------------------------------------------------------
let writeExec = {fWrite, fExecute}
echo readWrite + writeExec    # union:        {fRead, fWrite, fExecute}
echo readWrite * writeExec    # intersection: {fWrite}
echo readWrite - writeExec    # difference:   {fRead}

# `card` = cardinality (number of elements):
echo readWrite.card           # 2
