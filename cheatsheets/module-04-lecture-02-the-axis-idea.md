# Module 04, Lecture 02: The axis idea

*NumPy in 7 Days · Day 4 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

The axis you name is the one that disappears.

## Key ideas

- `m.sum(axis=0)` gives one total per column; `axis=1` one per row.
- A tuple collapses several axes: `cube.mean(axis=(1, 2))` gives one mean per sensor.
- `keepdims=True` keeps a length-1 axis so the result broadcasts back.
- Equal sizes hide a wrong axis: compare with a slow loop.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `.tolist()` | Plain Python lists with plain Python numbers. | `a.tolist()` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `.mean()` | The average, over everything or along an axis. | `cube.mean(axis=(1, 2))` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.max()` | The largest value. | `a.max()` |
| `np.random.default_rng` | A random generator; the same seed gives the same numbers. | `rng = np.random.default_rng(2024)` |
| `rng.normal()` | Random values from a bell curve with a mean and a spread. | `rng.normal(22.0, 3.0, size=(3, 7, 24))` |
| `np.testing.assert_allclose` | A test check that two arrays are close, with a clear failure message. | `np.testing.assert_allclose(a, b)` |
| `np.ones` | An array of ones with the given shape. | `np.ones((2, 3))` |

## Examples from the lecture

**The axis you name disappears** (`example_m04_l02_01.py`)

```python
import numpy as np
m = np.arange(12).reshape(3, 4)
print(m.sum())
# The axis you name is the axis that disappears.
print(m.sum(axis=0))
print(m.sum(axis=1))
```

Output:

```text
66
[12 15 18 21]
[ 6 22 38]
```

**Tuple axes on the greenhouse cube** (`example_m04_l02_02.py`)

```python
import numpy as np
g = np.zeros((3, 7, 24))
# A tuple of axes collapses several axes at once.
print(g.mean(axis=(1, 2)).shape)
print(g.mean(axis=(0, 1)).shape)
print(g.mean(axis=2).shape)
```

Output:

```text
(3,)
(24,)
(3, 7)
```

**Keepdims for row-wise division** (`example_m04_l02_03.py`)

```python
import numpy as np
m = np.arange(12).reshape(3, 4)
# keepdims=True keeps the collapsed axis, with length 1.
totals = m.sum(axis=1, keepdims=True)
print(totals.shape)
print((m / totals).sum(axis=1))
```

Output:

```text
(3, 1)
[1. 1. 1.]
```

**An axis that does not exist** (`example_m04_l02_04.py`)

```python
import numpy as np
m = np.arange(12).reshape(3, 4)
print(m.sum(axis=2))
```

Output (the last line of the error):

```text
numpy.exceptions.AxisError: axis 2 is out of bounds for array of dimension 2
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Axis 0 gives one total per column | `print(meals.sum(axis=0))` | `print(meals.sum(axis=1))` |
| The totals lost their axis | `shares = m / m.sum(axis=1)` | `shares = m / m.sum(axis=1, keepdims=True)` |
| Axis 0 collapsed the sensors | `print(cube.max(axis=0))` | `print(cube.max(axis=(1, 2)))` |

## What you write in this lecture

- `practice_m04_l02.py`: five reductions along chosen axes (`row_totals`, `column_means`, `per_sensor_max`, `normalize_rows`, `per_hour_mean`)
- `reference_m04_l02.py`: the answer key (`row_totals_loop`, `per_sensor_max_loop`, `per_hour_mean_loop`)
- `test_m04_l02.py`: tests against reference loops, on equal-sided data (5 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
