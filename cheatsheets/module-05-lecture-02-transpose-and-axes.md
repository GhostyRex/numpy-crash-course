# Module 05, Lecture 02: Transpose and moving axes

*NumPy in 7 Days · Day 5 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Transposing moves values with their labels; reshaping only re-cuts the sequence.

## Key ideas

- `m.T` swaps rows and columns; `cube.T` reverses every axis.
- `cube.transpose(1, 0, 2)` sets the new axis order.
- `np.moveaxis(a, -1, 0)` moves just one axis.
- The same shape doesn't mean the same data: check a cell. A transpose is a view.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `.T` | The transpose: reverses the order of the axes. | `m.T` |
| ★ `.transpose()` | Reorder the axes. | `cube.transpose(1, 0, 2)` |
| ★ `np.moveaxis` | Move one axis to a new position. | `np.moveaxis(cube, -1, 0)` |
| ★ `.flags` | Memory-layout facts, e.g. whether rows are stored side by side. | `m.flags["C_CONTIGUOUS"]` |
| ★ `np.prod` | Multiply the values together. | `np.prod((3, 7, 24))` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `np.shares_memory` | True if two arrays use the same memory (a view). | `np.shares_memory(a, b)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |

## Examples from the lecture

**Transpose versus reshape: same shape, different data** (`example_m05_l02_01.py`)

```python
import numpy as np
m = np.arange(6).reshape(2, 3)
# .T swaps the rows and the columns: a transpose.
print(m.T)
print(m.reshape(3, 2))
```

Output:

```text
[[0 3]
 [1 4]
 [2 5]]
[[0 1]
 [2 3]
 [4 5]]
```

**Transpose with an axis order** (`example_m05_l02_02.py`)

```python
import numpy as np
cube = np.arange(24).reshape(2, 3, 4)
# transpose(1, 0, 2) lists which old axis goes in each place.
days_first = cube.transpose(1, 0, 2)
print(days_first.shape)
print(days_first[2, 1, 3] == cube[1, 2, 3])
```

Output:

```text
(3, 2, 4)
True
```

**T reverses all axes; moveaxis moves one** (`example_m05_l02_03.py`)

```python
import numpy as np
cube = np.zeros((2, 3, 4))
# .T reverses every axis; np.moveaxis() moves just one.
print(cube.T.shape)
print(np.moveaxis(cube, -1, 0).shape)
```

Output:

```text
(4, 3, 2)
(4, 2, 3)
```

**Transpose is a view; memory layout** (`example_m05_l02_04.py`)

```python
import numpy as np
m = np.arange(6).reshape(2, 3)
print(np.shares_memory(m, m.T))
# flags show how the array sits in memory.
print(m.flags["C_CONTIGUOUS"])
print(m.T.flags["C_CONTIGUOUS"])
```

Output:

```text
True
True
False
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Reshape re-cut the data | `print(sales.reshape(3, 2)[0])` | `print(sales.T[0])` |
| T reverses every axis | `print(cube.T.shape)` | `print(cube.transpose(1, 0, 2).shape)` |
| Source and destination swapped | `print(np.moveaxis(cube, 0, -1).shape)` | `print(np.moveaxis(cube, -1, 0).shape)` |

## What you write in this lecture

- `practice_m05_l02.py`: five reorderings (`swap_rows_columns`, `days_first`, `hours_first`, `is_proper_transpose`, `last_axis_first`)
- `test_m05_l02.py`: parametrized tests, checked cell by cell (4 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
