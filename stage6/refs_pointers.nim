# Stage 6 — Memory, references, and pointers
#
# Run with: nim c -r refs_pointers.nim

# --- Value vs reference semantics (recap) --------------------------------
# `object` (and tuples) are VALUE types: assignment copies them.
type Point = object
  x, y: int

var p1 = Point(x: 1, y: 2)
var p2 = p1               # copies
p2.x = 99
echo p1.x                 # 1 (unchanged — p1 and p2 are independent)

# `ref object` is heap-allocated: assignment SHARES the same object.
type Node = ref object
  value: int

let n1 = Node(value: 10)
let n2 = n1               # n2 and n1 point to the SAME object
n2.value = 99
echo n1.value             # 99 (shared — changed through n2)

# A `let` ref can mutate the object it points to, but not be reassigned:
let fixed = Node(value: 1)
fixed.value = 2           # OK: mutating the pointed-to object
# fixed = Node(value: 3)  # Error: cannot reassign a `let` binding

# --- `var` parameters: pass by reference ---------------------------------
# A `var` parameter lets a proc modify the caller's variable in place,
# without copying or using a pointer explicitly.
proc increment(x: var int) =
  x += 1

var count = 0
increment(count)
increment(count)
echo count                # 2

# A non-`var` parameter receives a copy; changes don't escape:
proc tryAddOne(x: int) =
  discard                # (x += 1 here would only affect the local copy)

# --- `addr` and `ptr`: explicit pointers ---------------------------------
# `addr x` yields a pointer to x (type `ptr T`). Dereference with `[]`.
var value = 42
let p = addr value       # p: ptr int
echo p[]                 # 42
p[] = 100
echo value               # 100 (changed through the pointer)

# Field access through a pointer dereferences automatically:
type Buffer = object
  data: int
var buf = Buffer(data: 7)
let bufPtr = addr buf
bufPtr.data = 8          # automatic deref for `.`
echo buf.data            # 8
