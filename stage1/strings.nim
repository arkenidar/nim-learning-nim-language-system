# Stage 1 — Strings
#
# Run with: nim c -r strings.nim

import std/strutils    # common string helpers
import std/strformat   # string interpolation (fmt)

let first = "Hello"
let second = "World"

# --- Concatenation with `&` ----------------------------------------------
echo first & " " & second        # "Hello World"

# --- `$` converts any value to its string representation ------------------
let num = 42
echo "The answer is " & $num     # "The answer is 42"

# --- String interpolation with strformat ---------------------------------
# `fmt"..."` replaces {expr} with its value:
echo fmt"Interpolated: {first} {second}, answer = {num}"

# --- Common strutils helpers ---------------------------------------------
let text = "  Nim Language  "
echo text.strip()                # "Nim Language" (removes surrounding whitespace)
echo text.toUpper()              # "  NIM LANGUAGE  "
echo text.toLower()              # "  nim language  "

# split a string into a sequence of parts:
let csv = "apple,banana,cherry"
echo csv.split(',')              # @["apple", "banana", "cherry"]

echo "---".repeat(5)             # "---------------"

# --- Multi-line string literal -------------------------------------------
let multi = """line1
line2
line3"""
echo multi
