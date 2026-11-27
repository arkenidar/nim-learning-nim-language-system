# Stage 9 — Async (async/await)
#
# Run with: nim c -r async.nim

import std/asyncdispatch

# An `{.async.}` proc returns a `Future` and runs cooperatively. `await`
# suspends it until the future completes, letting other async tasks run.

proc delayedGreeting(name: string, ms: int): Future[string] {.async.} =
  await sleepAsync(ms)                 # simulate slow work
  result = "Hello, " & name

proc main() {.async.} =
  # Starting a future begins the work; both run "concurrently" (their sleeps
  # overlap instead of adding up).
  let fast = delayedGreeting("Alice", 200)
  let slow = delayedGreeting("Bob", 500)

  echo await fast                      # Hello, Alice (finishes first)
  echo await slow                      # Hello, Bob

waitFor main()                         # block until the main future completes
