# Module 02, Lecture 02: Slicing and views

*NumPy in 7 Days · Day 2 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

`start:stop:step` slices leave out `stop`, keep their axis, and return a view.

## Key ideas

- One slice per axis: `grid[1:3, ::2]`.
- A number drops an axis; a slice of length one keeps it: `m[0]` versus `m[0:1]`.
- A slice is a view: changing it changes the original.
- Use `.copy()` when you need an independent array.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.shares_memory` | True if two arrays use the same memory (a view). | `np.shares_memory(a, b)` |
| ★ `.copy()` | An independent copy, safe to change. | `b = a.copy()` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |
| `np.ones` | An array of ones with the given shape. | `np.ones((2, 3))` |

## Examples from the lecture

**1D slices: start, stop and step** (`example_m02_l02_01.py`)

```python
import numpy as np
a = np.array([10, 20, 30, 40, 50])
# a[start:stop] keeps start up to, not including, stop.
print(a[1:4])
# An empty start means from the start; an empty stop, to the end.
print(a[:2])
print(a[3:])
print(a[-3:])
# a[::step] takes every step-th element.
print(a[::2])
# A negative step walks backwards.
print(a[::-1])
```

Output:

```text
[20 30 40]
[10 20]
[40 50]
[30 40 50]
[10 30 50]
[50 40 30 20 10]
```

**2D slices, and integer versus slice** (`example_m02_l02_02.py`)

```python
import numpy as np
m = np.arange(12).reshape(3, 4)
# One slice per axis: rows first, then columns.
print(m[0:2, 1:3])
# A bare colon : means the whole axis.
print(m[:, 0])
print(m[:, 0].shape)
print(m[:, 0:1].shape)
```

Output:

```text
[[1 2]
 [5 6]]
[0 4 8]
(3,)
(3, 1)
```

**A slice is a view: writing to it writes to the original** (`example_m02_l02_03.py`)

```python
import numpy as np
a = np.array([10, 20, 30, 40, 50])
b = a[1:3]
b[0] = 99
print(a)
# np.shares_memory() checks whether two arrays share data.
print(np.shares_memory(a, b))
```

Output:

```text
[10 99 30 40 50]
True
```

**Copy makes an independent array** (`example_m02_l02_04.py`)

```python
import numpy as np
a = np.array([10, 20, 30, 40, 50])
# copy() makes a new array with its own memory.
c = a[1:3].copy()
c[0] = 99
print(a)
print(np.shares_memory(a, c))
```

Output:

```text
[10 20 30 40 50]
False
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| The stop is left out | `print(temps[1:3])` | `print(temps[1:4])` |
| A slice changed the original | `clean = raw[:2]` | `clean = raw[:2].copy()` |
| A slice keeps the axis | `print(table[:, 0:1].shape)` | `print(table[:, 0].shape)` |
| A step of 1 walks forwards | `print(count[::1])` | `print(count[::-1])` |

## What you write in this lecture

- `practice_m02_l02.py`: slices, a column, and safe copies (`every_other`, `middle_block`, `column`, `reversed_copy`, `zero_out_first_row`)
- `test_m02_l02.py`: tests for the practice file, including the input-unchanged pattern (5 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
