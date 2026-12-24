# Module 05, Lecture 01: Reshape, flatten, squeeze and rearranging

*NumPy in 7 Days · Day 5 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Reshape keeps values in reading order; a few tools repeat, pad, shift and flip arrays.

## Key ideas

- `a.reshape(3, 4)`; one dimension may be `-1` and is worked out.
- `reshape` and `ravel` usually return views; `flatten` always copies.
- `np.squeeze` removes length-1 axes; `np.expand_dims` adds one.
- `np.tile`, `np.repeat`, `np.pad`, `np.roll` (wraps around) and `np.flip`.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `.ravel()` | A flat version, a view when possible. | `m.ravel()` |
| ★ `.flatten()` | A flat copy, always independent. | `m.flatten()` |
| ★ `np.squeeze` | Remove axes of length 1. | `np.squeeze(a)` |
| ★ `np.expand_dims` | Add an axis of length 1. | `np.expand_dims(v, 1)` |
| ★ `np.tile` | Repeat the whole array. | `np.tile(a, 2)` |
| ★ `np.repeat` | Repeat each element. | `np.repeat(a, 2)` |
| ★ `np.pad` | Add a border around an array. | `np.pad(a, 1)` |
| ★ `np.roll` | Shift elements along an axis; the end wraps to the start. | `np.roll(a, 1)` |
| ★ `np.flip` | Reverse the order of elements. | `np.flip(a)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `np.shares_memory` | True if two arrays use the same memory (a view). | `np.shares_memory(a, b)` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |

## Examples from the lecture

**Reshape fills in reading order; -1 is worked out** (`example_m05_l01_01.py`)

```python
import numpy as np
a = np.arange(12)
# Values fill the new shape in reading order, row by row.
print(a.reshape(3, 4))
print(a.reshape(2, 6).shape)
# -1 asks NumPy to work that dimension out.
print(a.reshape(-1, 3).shape)
```

Output:

```text
[[ 0  1  2  3]
 [ 4  5  6  7]
 [ 8  9 10 11]]
(2, 6)
(4, 3)
```

**A size that does not divide raises an error** (`example_m05_l01_02.py`)

```python
import numpy as np
a = np.arange(12)
print(a.reshape(5, -1))
```

Output (the last line of the error):

```text
ValueError: cannot reshape array of size 12 into shape (5,newaxis)
```

**Reshape and ravel are views; flatten copies** (`example_m05_l01_03.py`)

```python
import numpy as np
b = np.arange(6)
c = b.reshape(2, 3)
c[0, 0] = 99
print(b[0])
# ravel() and flatten() both turn an array into 1D.
print(np.shares_memory(c, c.ravel()))
print(np.shares_memory(c, c.flatten()))
```

Output:

```text
99
True
False
```

**Squeeze, expand_dims, and the greenhouse table shape** (`example_m05_l01_04.py`)

```python
import numpy as np
# np.squeeze() drops axes of length 1; expand_dims adds one.
print(np.squeeze(np.zeros((1, 3, 1, 4))).shape)
print(np.expand_dims(np.arange(3), 1).shape)
print(np.zeros((3, 7, 24)).reshape(-1, 24).shape)
```

Output:

```text
(3, 4)
(3, 1)
(21, 24)
```

**Tile, repeat, pad, roll and flip** (`example_m05_l01_05.py`)

```python
import numpy as np
a = np.array([1, 2, 3])
# tile repeats the whole array; repeat repeats each element.
print(np.tile(a, 2), np.repeat(a, 2))
# pad adds a border, roll shifts with wraparound, flip reverses.
print(np.pad(a, 1), np.roll(a, 1), np.flip(a))
```

Output:

```text
[1 2 3 1 2 3] [1 1 2 2 3 3]
[0 1 2 3 0] [3 1 2] [3 2 1]
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Only one dimension may be -1 | `print(hourly.reshape(-1, -1).shape)` | `print(hourly.reshape(-1, 24).shape)` |
| Ravel gave a view | `flat = grid.ravel()` | `flat = grid.flatten()` |
| Roll by -1 brings the NEXT hour | `print(temps - np.roll(temps, -1))` | `print(temps - np.roll(temps, 1))` |

## What you write in this lecture

- `practice_m05_l01.py`: six reshaping functions (`hours_to_days`, `flat_copy`, `as_column`, `drop_single_axes`, `can_reshape`, `change_from_previous_hour`)
- `test_m05_l01.py`: tests for the practice file (6 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
