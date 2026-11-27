# Stage 7 — Exceptions
#
# Run with: nim c -r errors.nim

import std/strutils          # for parseInt

# --- Raising and catching -------------------------------------------------
# `raise` throws an exception; `try`/`except` catches it.
try:
  raise newException(ValueError, "something went wrong")
except ValueError as e:
  echo "caught: ", e.msg

# `finally` always runs (cleanup), whether or not an exception occurred:
try:
  echo "trying..."
  raise newException(IOError, "disk full")
except IOError:
  echo "caught IOError"
finally:
  echo "cleanup (always runs)"

# --- Catching multiple, and a catch-all ----------------------------------
try:
  let x = parseInt("not a number")   # raises ValueError
except ValueError:
  echo "bad number"
except:
  echo "some other error"            # catch-all

# --- Defining a custom exception ------------------------------------------
type MyError = object of CatchableError

proc risky(flag: bool) =
  if flag:
    raise newException(MyError, "custom failure")

try:
  risky(true)
except MyError as e:
  echo "custom: ", e.msg
