# Module 03, Lecture 04: Broadcasting in practice

*NumPy in 7 Days · Day 3 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

To work along an axis, give the vector its length on that axis and 1 everywhere else.

## Key ideas

- Per column and per last axis work as they are.
- Per row and per first axis need `np.newaxis`.
- Square shapes hide mistakes: a wrong axis raises no error.
- Test on non-square data and check one cell by hand.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.ones` | An array of ones with the given shape. | `np.ones((2, 3))` |
| `np.newaxis` | Adds a length-1 axis, e.g. to turn a vector into a column. | `v[:, np.newaxis]` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `np.full` | An array of one repeated value. | `np.full((2, 3), 7.5)` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |

## Examples from the lecture

**Per column as it is; per row with newaxis** (`example_m03_l04_01.py`)

```python
import numpy as np
m = np.array([[11, 22, 33], [13, 24, 35]])
# One value per column lines up with the last axis.
print(m - np.array([10, 20, 30]))
factors = np.array([2.0, 5.0])
print(np.ones((2, 3)) * factors[:, np.newaxis])
```

Output:

```text
[[1 2 3]
 [3 4 5]]
[[2. 2. 2.]
 [5. 5. 5.]]
```

**One value per sensor on the (3, 7, 24) cube** (`example_m03_l04_02.py`)

```python
import numpy as np
cube = np.zeros((3, 7, 24))
offsets = np.array([0.4, -0.6, 1.1])
# Two new axes line the offsets up with the first axis.
fixed = cube + offsets[:, np.newaxis, np.newaxis]
print(fixed.shape, fixed[2, 5, 13])
```

Output:

```text
(3, 7, 24) 1.1
```

**On a square grid the wrong alignment raises no error** (`example_m03_l04_03.py`)

```python
import numpy as np
sq = np.arange(9).reshape(3, 3)
v = np.array([10, 20, 30])
print(sq + v)
print(sq + v[:, np.newaxis])
```

Output:

```text
[[10 21 32]
 [13 24 35]
 [16 27 38]]
[[10 11 12]
 [23 24 25]
 [36 37 38]]
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Factors went along the columns | `print((ones * factors)[1])` | `print((ones * factors[:, np.newaxis])[1])` |
| Three offsets against 24 hours | `fixed = cube + offsets` | `fixed = cube + offsets[:, np.newaxis, np.newaxis]` |

## What you write in this lecture

- `practice_m03_l04.py`: along columns, rows, the first axis and the last axis (`center_columns`, `scale_rows`, `add_to_first_axis`, `add_to_last_axis`)
- `test_m03_l04.py`: tests on square and equal-sided inputs, checked cell by cell (4 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
