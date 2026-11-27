# mymath.nim — a helper module imported by modules.nim
#
# The `*` (asterisk) marks a symbol as *exported*: it becomes part of this
# module's public API (used for `export` re-exports, docs, and libraries).

proc add*(a, b: int): int =
  a + b

proc square*(x: int): int =
  x * x

const Version* = "1.0"

# A symbol WITHOUT `*` is private to this module — it cannot be imported
# from other modules.
proc helper(a: int): int =
  a - 1
