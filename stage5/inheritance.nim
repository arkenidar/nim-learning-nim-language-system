# Stage 5 — Object inheritance and methods
#
# Run with: nim c -r inheritance.nim

# --- Defining an inheritance hierarchy ------------------------------------
# Inheritance works with `ref object` types that ultimately derive from
# `RootObj`. Derived objects get their own fields PLUS the inherited ones.
type
  Animal = ref object of RootObj
    name: string

  Dog = ref object of Animal
    barks: bool

  Cat = ref object of Animal
    livesLeft: int

let d = Dog(name: "Rex", barks: true)
let c = Cat(name: "Whiskers", livesLeft: 9)

echo d.name, " barks=", d.barks          # Rex barks=true
echo c.name, " livesLeft=", c.livesLeft  # Whiskers livesLeft=9

# --- Upcasting (a Dog is an Animal) --------------------------------------
# Store different subtypes in one collection of the base type:
let animals: seq[Animal] = @[d, c]
for a in animals:
  echo a.name

# --- Runtime type checks with `of` ---------------------------------------
let a: Animal = d
echo a of Dog          # true
echo a of Cat          # false

# --- `method`: dynamic dispatch -------------------------------------------
# A `method` chooses the implementation by the RUNTIME type of its first
# argument (like virtual methods in C++/Java). The base method is marked
# with {.base.}.
method speak(a: Animal): string {.base.} =
  "..."
method speak(d: Dog): string =
  "Woof! I'm " & d.name
method speak(c: Cat): string =
  "Meow! I'm " & c.name

echo a.speak()          # Woof! I'm Rex (dispatches on runtime type Dog)

for animal in animals:
  echo animal.speak()   # Woof! / Meow!

# --- Contrast: `proc` is statically dispatched ----------------------------
# A regular `proc` is resolved by the DECLARED type at compile time, not the
# runtime type. Here a `Dog` stored as `Animal` is treated as a plain Animal.
proc describe(a: Animal): string =
  "an animal"

echo a.describe()       # "an animal" (static, by declared type)
