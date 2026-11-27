# Stage 5 — Variant objects (case objects)
#
# Run with: nim c -r case_objects.nim

# A variant object (a.k.a. "case object") is ONE type that can hold one of
# several shapes, discriminated by a "kind" field — like a tagged union in
# other languages. Fields that appear before the `case` are common to all
# variants.

type
  ShapeKind = enum
    skCircle, skRectangle, skPoint

  Shape = object
    color: string               # common field (every variant has it)
    case kind: ShapeKind        # the discriminator
    of skCircle:
      radius: float
    of skRectangle:
      width, height: float
    of skPoint:
      discard                  # this variant has no extra fields

# Construct each variant:
let circle = Shape(color: "red", kind: skCircle, radius: 5.0)
let rect = Shape(color: "blue", kind: skRectangle, width: 4.0, height: 3.0)
let point = Shape(color: "green", kind: skPoint)

# Access the common field from any variant:
echo circle.color       # red

# Use `case` on the discriminator to safely access branch-specific fields:
proc area(s: Shape): float =
  case s.kind
  of skCircle:
    3.14159 * s.radius * s.radius
  of skRectangle:
    s.width * s.height
  of skPoint:
    0.0

echo area(circle)       # 78.53975
echo area(rect)         # 12.0
echo area(point)        # 0.0
