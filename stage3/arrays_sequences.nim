# Stage 3 — Arrays (fixed) and Sequences (dynamic)
#
# Run with: nim c -r arrays_sequences.nim

# --- Array: fixed length, value type --------------------------------------
let fixed: array[3, int] = [1, 2, 3]
echo fixed             # [1, 2, 3]
echo fixed[0]          # 1 (indexing)
echo fixed.len         # 3 (length)
echo fixed.low         # 0 (lowest index)
echo fixed.high        # 2 (highest index)

# Array with inferred length/type:
let letters = ['a', 'b', 'c']
echo letters

# --- Sequence: dynamic length, `@[...]` literal ---------------------------
var nums: seq[int] = @[1, 2, 3]
echo nums
nums.add(4)            # append
echo nums              # @[1, 2, 3, 4]
echo nums.len          # 4

# --- Insert and delete ----------------------------------------------------
nums.insert(0, 0)      # insert 0 at index 0
echo nums              # @[0, 1, 2, 3, 4]

# `del` removes an element in O(1) but does NOT preserve order:
# it moves the last element into the removed slot.
nums.del(0)
echo nums              # @[4, 1, 2, 3]  (order changed!)

# Order-preserving removal (drop the first element) via slicing:
nums = nums[1..^1]
echo nums              # @[1, 2, 3]

# Turn an array into a sequence with `@`:
let arr = [10, 20, 30]
let asSeq = @arr
echo asSeq

# --- Slicing --------------------------------------------------------------
let n = @[1, 2, 3, 4]
echo n[0..1]           # @[1, 2]   (inclusive range)
echo n[1..^1]          # @[2, 3, 4]  (^1 = last element)
echo n[^1]             # 4 (last element)

# --- Preallocate with newSeq ----------------------------------------------
var empty = newSeq[int](3)   # [0, 0, 0]
echo empty
empty[0] = 99
echo empty                    # @[99, 0, 0]

# --- Multidimensional array -------------------------------------------------
let grid: array[2, array[3, int]] = [[1, 2, 3], [4, 5, 6]]
echo grid[1][2]       # 6
