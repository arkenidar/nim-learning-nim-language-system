# nim_learning.nimble — Nimble build file with tasks.
#
#   nimble all           compile & run every lesson (stages 1–9)
#   nimble checkall      compile-only check of every file
#   nimble cleanbin      remove compiled binaries (bin/)
#   nimble c -r <file>   build & run a single lesson
#   nimble tasks         list available tasks

version       = "1.0.0"
author        = "arkenidar"
description   = "Learning the Nim language progressively (stages 1–9)"
license       = "MIT"
srcDir        = "."
skipDirs      = @["bin"]

const lessons = @[
  "stage1/hello.nim", "stage1/variables.nim", "stage1/strings.nim",
  "stage2/control_flow.nim", "stage2/loops.nim",
  "stage3/tuples.nim", "stage3/arrays_sequences.nim", "stage3/enums_sets.nim",
  "stage3/objects.nim", "stage3/collections.nim",
  "stage4/procs.nim", "stage4/returns.nim", "stage4/generics.nim",
  "stage5/type_aliases.nim", "stage5/inheritance.nim", "stage5/case_objects.nim",
  "stage6/refs_pointers.nim",
  "stage7/modules.nim", "stage7/errors.nim", "stage7/options.nim",
  "stage8/templates.nim", "stage8/macros.nim",
  "stage9/files.nim", "stage9/async.nim",
]

const sources = lessons & @["stage7/mymath.nim"]

task all, "Compile & run every lesson":
  for f in lessons:
    echo "=== ", f, " ==="
    exec "nim c -r --hints:off --warnings:off " & f

task checkall, "Compile-only check of every file":
  for f in sources:
    exec "nim c --hints:off " & f
  echo "All files compile cleanly."

task cleanbin, "Remove compiled binaries (bin/)":
  exec "rm -rf bin"
