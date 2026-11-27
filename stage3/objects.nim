# Stage 3 — Objects
#
# Run with: nim c -r objects.nim

type
  # A plain `object` is a value type: assigning it copies the whole object.
  Point = object
    x, y: int

  Person = object
    name: string
    age: int

# --- Creating and using an object -----------------------------------------
var p: Point
p.x = 3
p.y = 4
echo "Point: (", p.x, ", ", p.y, ")"

# Object construction literal:
let q = Point(x: 10, y: 20)
echo q.x, ", ", q.y

# --- Value semantics: assignment copies -----------------------------------
let q2 = q
echo "q2: ", q2.x          # 10 (an independent copy)

# --- ref object: heap-allocated, reference (shared) semantics -------------
type
  Node = ref object
    value: int
    next: Node             # can refer to itself (linked list!)

let a = Node(value: 1)
let b = a                  # b points to the SAME object as a
b.value = 99
echo a.value               # 99 (changed through b!)

# `nil` is the default for refs:
var empty: Node
echo empty.isNil           # true

# Dereferencing is automatic — use `.` directly on the ref.
echo a.value               # 99

# --- Objects with default field values ------------------------------------
type
  Config = object
    name: string
    retries: int = 3       # default value

let cfg = Config(name: "app")
echo cfg.retries           # 3 (default, since it was not provided)
