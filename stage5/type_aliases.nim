# Stage 5 — Type aliases, distinct types, conversions
#
# Run with: nim c -r type_aliases.nim

# --- Type alias -----------------------------------------------------------
# A type alias gives an existing type a new name; it is a pure synonym.
type
  UserId = int
  Name = string

let id: UserId = 42
let n: Name = "Ada"

# Synonyms are fully interchangeable — no conversion needed either way:
let plainInt: int = id
echo plainInt                 # 42

# --- `distinct` type ------------------------------------------------------
# A distinct type has the SAME underlying representation but is a NEW type.
# The compiler will not let you mix it with its base type (or other distinct
# types), preventing whole classes of bugs (e.g. meters vs seconds).
type
  Meters = distinct float
  Seconds = distinct float

let distance = Meters(100.0)
let time = Seconds(9.8)

# Mixing distinct types is a compile error — which is the point!
# echo distance + time        # Error: type mismatch

# Convert back to the base type explicitly when you really mean it:
echo float(distance) + float(time)    # 109.8

# --- Conversion syntax: TargetType(value) ---------------------------------
let x: int = 42
echo float(x)                 # 42.0  (int -> float, widening)

# Narrowing conversions must fit in the target type. Nim checks ranges by
# default, so an out-of-range conversion raises a RangeDefect:
let small: int = 100
echo int8(small)              # 100  (fits in -128 .. 127)

# echo int8(300)              # would raise: RangeDefect (300 not in -128..127)

# --- Enum conversions -----------------------------------------------------
type Color = enum red, green, blue
echo ord(red)                 # 0    (enum -> int)
echo Color(2)                 # blue (int -> enum)
echo $red                     # "red" (enum -> string, via $)
