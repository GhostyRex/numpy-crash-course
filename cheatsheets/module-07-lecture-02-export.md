# Module 07, Lecture 02: Capstone stage 5: pack the week for export

*NumPy in 7 Days · Day 7 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Pack the week three ways for its readers and save it exactly.

## Key ideas

- `clean.reshape(-1, 24)` gives one row per sensor and day, in sensor order.
- `np.vstack([table, table.mean(axis=0)])` adds a summary row.
- `transpose(1, 0, 2)` gives days first; `np.split(..., axis=1)` gives one report per day.
- Transposing before reshaping changes the row order.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.vstack` | Stack rows; a flat array becomes one new row. | `np.vstack([table, row])` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `.mean()` | The average, over everything or along an axis. | `cube.mean(axis=(1, 2))` |
| `np.split` | Split into equal pieces, or at given positions. | `np.split(a, [2, 5])` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `.transpose()` | Reorder the axes. | `cube.transpose(1, 0, 2)` |
| `np.save` | Write an array to a .npy file, exactly. | `np.save(path, a)` |
| `np.load` | Read an array from a .npy file. | `np.load(path)` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |
| `np.prod` | Multiply the values together. | `np.prod((3, 7, 24))` |
| `np.testing.assert_allclose` | A test check that two arrays are close, with a clear failure message. | `np.testing.assert_allclose(a, b)` |
| `np.ones` | An array of ones with the given shape. | `np.ones((2, 3))` |

## Examples from the lecture

**Vstack adds a summary row** (`example_m07_l02_01.py`)

```python
import numpy as np
table = np.arange(6.0).reshape(2, 3)
# np.vstack() stacks arrays as rows; a 1D array is one row.
print(np.vstack([table, table.mean(axis=0)]))
```

Output:

```text
[[0.  1.  2. ]
 [3.  4.  5. ]
 [1.5 2.5 3.5]]
```

**Daily slices from split** (`example_m07_l02_02.py`)

```python
import numpy as np
cube = np.arange(24).reshape(2, 3, 4)
pieces = np.split(cube, 3, axis=1)
print(pieces[1].shape, pieces[1][:, 0, :].shape)
print(pieces[1][:, 0, :])
```

Output:

```text
(2, 1, 4) (2, 4)
[[ 4  5  6  7]
 [16 17 18 19]]
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Transposing first changed the row order | `table = cube.transpose(1, 0, 2).reshape(-1, 4)` | `table = cube.reshape(-1, 4)` |
| A mean per row has the wrong length | `means = table.mean(axis=1)` | `means = table.mean(axis=0)` |

## What you write in this lecture

- `capstone/export.py`: stage 5: table, day-major layout, daily slices, saving (`weekly_table`, `day_major`, `day_reports`, `save_table`)
- `capstone/test_export.py`: parametrized tests for stage 5 (`numbered`, `test_weekly_table`, `test_layouts_keep_labels`, `test_save_table`)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
