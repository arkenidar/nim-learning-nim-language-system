# Stage 9 — Files and command-line arguments
#
# Run with: nim c -r files.nim hello world

import std/os              # command-line args and file helpers
# (readFile, writeFile, and lines are in the `system` module.)

# --- Command-line arguments ----------------------------------------------
echo "program: ", paramStr(0)                 # the executable path
let args = commandLineParams()                # arguments (no program name)
for i, a in args:
  echo "arg ", i, ": ", a

# --- Writing and reading a file ------------------------------------------
let path = "example.txt"
writeFile(path, "Hello, file!\nSecond line.\n")

echo "--- whole file ---"
echo readFile(path)                           # read entire file as a string

echo "--- line by line ---"
for line in lines(path):                      # stream line by line
  echo "line: ", line

# --- Checking existence and removing -------------------------------------
echo fileExists(path)                         # true
removeFile(path)                              # cleanup
echo fileExists(path)                         # false
