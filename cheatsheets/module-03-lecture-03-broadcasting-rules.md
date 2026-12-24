# Module 03, Lecture 03: The broadcasting rules

*NumPy in 7 Days · Day 3 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Line shapes up on the right; each pair of sizes must be equal or one of them must be 1.

## Key ideas

- `(3, 4)` with `(4,)` works; `(3, 4)` with `(3,)` doesn't.
- `v[:, np.newaxis]` turns a vector into a column of shape `(n, 1)`.
- `np.broadcast_shapes(a, b)` tells you the result shape, or raises `ValueError`.
- `np.meshgrid(x, y, indexing="ij")` builds coordinate grids.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.broadcast_shapes` | The shape two shapes broadcast to, or an error. | `np.broadcast_shapes((3, 1), (4,))` |
| ★ `np.newaxis` | Adds a length-1 axis, e.g. to turn a vector into a column. | `v[:, np.newaxis]` |
| ★ `np.meshgrid` | Coordinate grids from two vectors. | `np.meshgrid(x, y, indexing="ij")` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |

## Examples from the lecture

**A row is added to every row of a grid** (`example_m03_l03_01.py`)

```python
import numpy as np
m = np.arange(12).reshape(3, 4)
row = np.array([100, 200, 300, 400])
# Broadcasting stretches the smaller array to fit the bigger.
print(m + row)
```

Output:

```text
[[100 201 302 403]
 [104 205 306 407]
 [108 209 310 411]]
```

**Three values against four columns fails** (`example_m03_l03_02.py`)

```python
import numpy as np
m = np.arange(12).reshape(3, 4)
col = np.array([10, 20, 30])
print(m + col)
```

Output (the last line of the error):

```text
ValueError: operands could not be broadcast together with shapes (3,4) (3,)
```

**Broadcast_shapes checks the rule for you** (`example_m03_l03_03.py`)

```python
import numpy as np
# np.broadcast_shapes() gives the shape two shapes make.
print(np.broadcast_shapes((3, 1), (1, 4)))
print(np.broadcast_shapes((2, 3, 4), (3, 1)))
print(np.broadcast_shapes((5,), (5,)))
```

Output:

```text
(3, 4)
(2, 3, 4)
(5,)
```

**Np.newaxis turns three values into a column** (`example_m03_l03_04.py`)

```python
import numpy as np
m = np.arange(12).reshape(3, 4)
col = np.array([10, 20, 30])
# col[:, np.newaxis] adds an axis: the values form a column.
print(col[:, np.newaxis].shape)
print(m + col[:, np.newaxis])
```

Output:

```text
(3, 1)
[[10 11 12 13]
 [24 25 26 27]
 [38 39 40 41]]
```

**A grid from a column and a row; meshgrid** (`example_m03_l03_05.py`)

```python
import numpy as np
column = np.arange(1, 4)[:, np.newaxis]
table = column * np.arange(1, 5)
print(table)
r = np.arange(3)
c = np.arange(4)
# np.meshgrid() builds every row number and column number.
rows, cols = np.meshgrid(r, c, indexing="ij")
print(rows.shape, cols[2, 3])
```

Output:

```text
[[ 1  2  3  4]
 [ 2  4  6  8]
 [ 3  6  9 12]]
(3, 4) 3
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Three values against four columns | `print((scores + bonus)[2])` | `print((scores + bonus[:, np.newaxis])[2])` |
| Two flat arrays of different lengths | `table = rows * cols` | `table = rows[:, np.newaxis] * cols` |
| The column decides the rows | `print((suppliers[:, np.newaxis] - shops).shape)` | `print((shops[:, np.newaxis] - suppliers).shape)` |

## What you write in this lecture

- `practice_m03_l03.py`: rows, tables, differences, and the rule itself (`add_column`, `multiplication_table`, `pairwise_differences`, `can_broadcast`)
- `test_m03_l03.py`: tests for the practice file, checked against np.broadcast_shapes (4 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
