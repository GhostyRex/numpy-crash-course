# Module 04, Lecture 04: Cumulative, change, standardizing and trends

*NumPy in 7 Days · Day 4 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Running totals, changes, z-scores and trend lines.

## Key ideas

- `np.cumsum` keeps the shape; `np.diff` gives one value fewer.
- A z-score is `(a - a.mean()) / a.std()`.
- Standardizing along an axis needs `keepdims=True`, especially on square data.
- `np.polyfit(x, y, 1)` returns the slope and the start of the best line.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.cumsum` | Running totals. | `np.cumsum(a)` |
| ★ `np.diff` | Differences between neighbours; one value fewer. | `np.diff(a)` |
| ★ `np.polyfit` | Fit a polynomial; degree 1 gives the slope and the start of a line. | `np.polyfit(x, y, 1)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.mean()` | The average, over everything or along an axis. | `cube.mean(axis=(1, 2))` |
| `.std()` | The standard deviation; ddof=1 for a sample. | `a.std(ddof=1)` |
| `np.round` | Round every element; halves go to the nearest even number. | `np.round(a, 2)` |
| `np.isclose` | Element-wise equality with a tolerance, for decimals. | `np.isclose(0.1 + 0.2, 0.3)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `.max()` | The largest value. | `a.max()` |
| `np.abs` | The absolute value of every element. | `np.abs(a)` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |
| `np.testing.assert_allclose` | A test check that two arrays are close, with a clear failure message. | `np.testing.assert_allclose(a, b)` |

## Examples from the lecture

**Cumsum and diff** (`example_m04_l04_01.py`)

```python
import numpy as np
savings = np.array([5, 10, 5, 20])
# np.cumsum() gives the running total.
print(np.cumsum(savings))
# np.diff() gives the change from each value to the next.
print(np.diff(np.array([1, 4, 9, 16])))
```

Output:

```text
[ 5 15 20 40]
[3 5 7]
```

**Z-scores** (`example_m04_l04_02.py`)

```python
import numpy as np
a = np.array([1, 5, 9, 3, 7])
# A z-score is how many spreads a value sits from the mean.
z = (a - a.mean()) / a.std()
print(np.round(z, 3))
print(np.isclose(z.mean(), 0))
print(np.isclose(z.std(), 1))
```

Output:

```text
[-1.414  0.     1.414 -0.707  0.707]
True
True
```

**Standardizing each row with keepdims** (`example_m04_l04_03.py`)

```python
import numpy as np
m = np.array([[1.0, 2.0, 3.0],
              [10.0, 20.0, 30.0],
              [100.0, 200.0, 300.0]])
mean = m.mean(axis=1, keepdims=True)
std = m.std(axis=1, keepdims=True)
print(np.round((m - mean) / std, 3)[2])
```

Output:

```text
[-1.225  0.     1.225]
```

**A trend line with polyfit** (`example_m04_l04_04.py`)

```python
import numpy as np
hours = np.arange(6)
temps = np.array([20.0, 20.5, 21.1,
                  21.4, 22.0, 22.6])
# np.polyfit(x, y, 1) fits the best straight line.
slope, start = np.polyfit(hours, temps, 1)
print(round(slope, 2), round(start, 2))
```

Output:

```text
0.51 20.0
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| On a square grid the means went along the columns | `print((m - m.mean(axis=1))[0])` | `print((m - m.mean(axis=1, keepdims=True))[0])` |
| A drop is negative, so max misses it | `print(np.diff(temps).max())` | `print(np.abs(np.diff(temps)).max())` |

## What you write in this lecture

- `practice_m04_l04.py`: six functions (`running_total`, `step_changes`, `z_scores`, `standardize_rows`, `biggest_jump`, `trend_per_hour`)
- `test_m04_l04.py`: tests for the practice file (5 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
