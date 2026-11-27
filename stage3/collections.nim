# Stage 3 — Collections: Tables and friends
#
# Run with: nim c -r collections.nim

import std/tables

# --- Table: key -> value (unordered hash map) -----------------------------
var ages = {"alice": 30, "bob": 25}.toTable
ages["carol"] = 40          # add/update
echo ages["alice"]          # 30

# Check existence:
echo ages.hasKey("bob")     # true
echo "dave" in ages         # false

# Iterate over keys, values, and key/value pairs:
for name in ages.keys:
  echo "key: ", name
for age in ages.values:
  echo "value: ", age
for name, age in ages.pairs:
  echo name, " is ", age

# `getOrDefault` returns a default instead of raising a KeyError:
echo ages.getOrDefault("dave", -1)   # -1

# --- OrderedTable: preserves insertion order ------------------------------
var ordered = initOrderedTable[string, int]()
ordered["first"] = 1
ordered["second"] = 2
ordered["third"] = 3
echo ordered                # keeps first, second, third order

# --- CountTable: counts occurrences ---------------------------------------
var counts = initCountTable[string]()
counts.inc("apple")
counts.inc("apple")
counts.inc("banana")
echo counts["apple"]        # 2
echo counts.largest         # ("apple", 2)
