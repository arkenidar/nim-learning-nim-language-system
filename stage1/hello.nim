# Stage 1 — First contact: Hello, Nim!
#
# Run this file with:
#   nim c -r hello.nim
#
# `nim c` compiles, `-r` runs the result. The first `echo` below always runs,
# because top-level statements are executed when a module is compiled.

# `echo` writes a line to standard output, like `print` in other languages.
echo "Hello, Nim!"

# Comments start with `#`.
# Nim also supports block comments: #[ ... ]#

# `when isMainModule` is a compile-time condition. It is true only when this
# file is the "main" module (compiled/run directly), NOT when it is imported
# by another file. Use it to separate a module's demo/test code from its
# reusable definitions.
when isMainModule:
  echo "This file is running as the main module."
