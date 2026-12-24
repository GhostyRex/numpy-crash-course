# Module 02, Lecture 04: Fancy indexing and finding positions

*NumPy in 7 Days · Day 2 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Pick elements by lists of positions, find coordinates with `argwhere`, and choose values with `where`.

## Key ideas

- `a[[3, 0, 2]]` picks those positions in that order, as a copy.
- Two lists pair up into coordinates: `grid[[0, 2], [1, 3]]`.
- `np.argwhere(mask)` gives one row of coordinates per True value.
- `np.where(mask, x, y)` takes from `x` where the mask is True, else from `y`.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.where` | With one argument: the positions of true values. With three: choose x or y. | `np.where(a > 2, a, 0)` |
| ★ `np.argwhere` | The coordinates of every true value, one row each. | `np.argwhere(a > 28)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |

## Examples from the lecture

**Fancy indexing: chosen positions, and coordinate pairs** (`example_m02_l04_01.py`)

```python
import numpy as np
a = np.array([10, 20, 30, 40, 50])
# A list of positions picks them, in that order.
print(a[[0, 3, 1]])
m = np.arange(12).reshape(3, 4)
# Two position lists pair up into (row, column) pairs.
print(m[[0, 1], [2, 3]])
```

Output:

```text
[10 40 20]
[2 7]
```

**Where and argwhere find positions** (`example_m02_l04_02.py`)

```python
import numpy as np
x = np.array([1, 5, 9, 3, 7])
# np.where(test) gives the positions where it is True.
print(np.where(x > 4))
grid = np.array([[1, 9], [8, 2]])
# np.argwhere() gives one row of coordinates per match.
print(np.argwhere(grid > 5))
```

Output:

```text
(array([1, 2, 4]),)
[[0 1]
 [1 0]]
```

**Where chooses values; the first match** (`example_m02_l04_03.py`)

```python
import numpy as np
x = np.array([1, 5, 9, 3, 7])
# np.where(test, a, b) takes a where True, b elsewhere.
print(np.where(x > 4, "hot", "ok"))
# [0] takes the index array out of where's tuple.
found = np.where(x > 4)[0]
print(found[0])
```

Output:

```text
['ok' 'hot' 'hot' 'ok' 'hot']
1
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Two lists pick pairs, not a block | `print(seats[[0, 1], [2, 3]].shape)` | `print(seats[0:2, 2:4].shape)` |
| Where returns a tuple of index arrays | `print(len(np.where(x > 4)))` | `print(len(np.where(x > 4)[0]))` |
| An empty result has no first element | `print(found[0])` | `print(found[0] if len(found) else -1)` |

## What you write in this lecture

- `practice_m02_l04.py`: reorder, pick, find, label, first match (`reorder_rows`, `pick_cells`, `positions_above`, `label_hot`, `first_index_above`)
- `test_m02_l04.py`: tests for the practice file (5 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
