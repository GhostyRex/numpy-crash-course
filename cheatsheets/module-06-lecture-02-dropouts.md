# Module 06, Lecture 02: Capstone stage 1: find and fill the dropouts

*NumPy in 7 Days · Day 6 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Find the missing readings and fill each one with its own sensor's mean.

## Key ideas

- `np.isnan(week)` marks the gaps; `.sum(axis=(1, 2))` counts them per sensor.
- `np.nanmean(week, axis=(1, 2), keepdims=True)` gives each sensor's mean.
- `np.where(gaps, means, week)` fills only the gaps and returns a new array.
- The mean of anything with a gap is `nan`.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.nan` | Not a number: NumPy's marker for a missing decimal value. | `np.array([1.0, np.nan])` |
| `np.nanmean` | The mean, skipping missing values. | `np.nanmean(week, axis=(1, 2))` |
| `.ravel()` | A flat version, a view when possible. | `m.ravel()` |
| `np.where` | With one argument: the positions of true values. With three: choose x or y. | `np.where(a > 2, a, 0)` |
| `np.isnan` | True where a value is missing (nan). | `np.isnan(a)` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `.any()` | True if at least one value is true. | `(a > 28).any()` |
| `.all()` | True if every value is true. | `(a > 0).all()` |

## Examples from the lecture

**Nanmean per row, then where to fill** (`example_m06_l02_01.py`)

```python
import numpy as np
fridge = np.array([[4.0, np.nan, 5.0],
                   [6.0, 7.0, np.nan]])
means = np.nanmean(fridge, axis=1, keepdims=True)
print(means.ravel())
print(np.where(np.isnan(fridge), means, fridge))
```

Output:

```text
[4.5 6.5]
[[4.  4.5 5. ]
 [6.  7.  6.5]]
```

**Counting gaps per row** (`example_m06_l02_02.py`)

```python
import numpy as np
fridge = np.array([[4.0, np.nan, 5.0],
                   [6.0, np.nan, np.nan]])
print(np.isnan(fridge).sum(axis=1))
print(np.isnan(fridge).any())
```

Output:

```text
[1 2]
True
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Mean of a row with a gap is nan | `means = rooms.mean(axis=1, keepdims=True)` | `means = np.nanmean(rooms, axis=1, keepdims=True)` |
| One mean for the whole table | `means = np.nanmean(rooms)` | `means = np.nanmean(rooms, axis=1, keepdims=True)` |

## What you write in this lecture

- `capstone/dropouts.py`: stage 1: find, count and fill the dropouts (`find_dropouts`, `dropouts_per_sensor`, `fill_dropouts`)
- `capstone/test_dropouts.py`: tests for stage 1 (3 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
