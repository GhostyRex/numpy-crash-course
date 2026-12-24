# Module 02, Lecture 01: Indexing

*NumPy in 7 Days · Day 2 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Index from 0, count back from the end with negatives, and give one index per axis.

## Key ideas

- `a[0]` is the first element, `a[-1]` the last.
- In 2D and 3D, separate indices with commas: `grid[row, col]`, `cube[s, d, h]`.
- Fewer indices than axes give a smaller array, e.g. `cube[2]` is one sensor's week.
- An index past the end raises `IndexError`.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |

## Examples from the lecture

**1D indexing: from the front and from the end** (`example_m02_l01_01.py`)

```python
import numpy as np
a = np.array([10, 20, 30, 40, 50])
# Indexes start at 0, so a[3] is the fourth element.
print(a[0])
print(a[3])
# A negative index counts back from the end.
print(a[-1])
print(a[-2])
```

Output:

```text
10
40
50
40
```

**Going past the end raises an IndexError** (`example_m02_l01_02.py`)

```python
import numpy as np
a = np.array([10, 20, 30, 40, 50])
print(a[5])
```

Output (the last line of the error):

```text
IndexError: index 5 is out of bounds for axis 0 with size 5
```

**2D indexing: one index per axis** (`example_m02_l01_03.py`)

```python
import numpy as np
# reshape(3, 4) arranges the values in 3 rows of 4.
m = np.arange(12).reshape(3, 4)
print(m)
# m[row, column] reads one cell: one index per axis.
print(m[1, 2])
print(m[-1, -1])
# One index on a 2D array gives a whole row.
print(m[1])
```

Output:

```text
[[ 0  1  2  3]
 [ 4  5  6  7]
 [ 8  9 10 11]]
6
11
[4 5 6 7]
```

**3D indexing: block, row, column** (`example_m02_l01_04.py`)

```python
import numpy as np
cube = np.arange(24).reshape(2, 3, 4)
print(cube[1, 2, 3])
# Fewer indices than axes give a smaller array.
print(cube[1].shape)
```

Output:

```text
23
(3, 4)
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Counting from one instead of zero | `print(jars[3])` | `print(jars[2])` |
| Index 5 is past the end of five elements | `print(hours[5])` | `print(hours[-1])` |
| Row and column swapped | `print(lockers[1, 2])` | `print(lockers[2, 1])` |
| Two indices on a 3D array return a row, not a value | `print(cube[1, 2])` | `print(cube[1, 2, 3])` |

## What you write in this lecture

- `practice_m02_l01.py`: last element, corners, one cell, one row (`last_element`, `corner_values`, `get_cell`, `row_of`)
- `test_m02_l01.py`: tests for the practice file (4 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
