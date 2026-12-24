# Module 04, Lecture 01: Aggregates and missing values

*NumPy in 7 Days · Day 4 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Aggregates reduce many values to one, and one `nan` poisons them unless you use the nan versions.

## Key ideas

- `sum`, `mean`, `min`, `max`, and `np.ptp` for the range.
- The sum of a mask counts; its mean is a fraction.
- `any()` and `all()` answer yes or no.
- `np.nanmean`, `np.nansum` and `np.isnan` deal with missing values. An empty array has no max.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `.mean()` | The average, over everything or along an axis. | `cube.mean(axis=(1, 2))` |
| ★ `.min()` | The smallest value. | `a.min()` |
| ★ `np.ptp` | The range: largest minus smallest. | `np.ptp(a)` |
| ★ `.any()` | True if at least one value is true. | `(a > 28).any()` |
| ★ `.all()` | True if every value is true. | `(a > 0).all()` |
| ★ `np.nan` | Not a number: NumPy's marker for a missing decimal value. | `np.array([1.0, np.nan])` |
| ★ `np.nanmean` | The mean, skipping missing values. | `np.nanmean(week, axis=(1, 2))` |
| ★ `np.nansum` | The sum, skipping missing values. | `np.nansum(a)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `.max()` | The largest value. | `a.max()` |
| `np.isnan` | True where a value is missing (nan). | `np.isnan(a)` |
| `.size` | The total number of elements. | `a.size` |

## Examples from the lecture

**Sum, mean, min, max and ptp** (`example_m04_l01_01.py`)

```python
import numpy as np
a = np.array([1, 5, 9, 3, 7])
# Aggregates turn many numbers into one: sum, mean, min, max.
print(a.sum(), a.mean())
print(a.min(), a.max())
# np.ptp() gives the spread: the largest minus the smallest.
print(np.ptp(a))
```

Output:

```text
25 5.0
1 9
8
```

**Counting, fractions, any and all with a mask** (`example_m04_l01_02.py`)

```python
import numpy as np
a = np.array([1, 5, 9, 3, 7])
hot = a > 4
# A mask's sum counts; its mean is the share of True values.
print(hot.sum(), hot.mean())
# any() asks if one is True; all() asks if every one is.
print(hot.any(), hot.all())
```

Output:

```text
3 0.6
True False
```

**Nan poisons a reduction; the nan-aware versions skip it** (`example_m04_l01_03.py`)

```python
import numpy as np
# np.nan marks a missing value: not a number.
x = np.array([1.0, np.nan, 3.0])
print(x.mean())
# np.nanmean and np.nansum skip the nan values.
print(np.nanmean(x), np.nansum(x))
print(np.isnan(x).sum())
```

Output:

```text
nan
2.0 4.0
1
```

**An empty array has no maximum** (`example_m04_l01_04.py`)

```python
import numpy as np
empty = np.array([])
print(empty.max())
```

Output (the last line of the error):

```text
ValueError: zero-size array to reduction operation maximum which has no identity
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Sum counts; mean gives the fraction | `print((sun_hours > 5).sum())` | `print((sun_hours > 5).mean())` |
| One nan makes the mean nan | `print(readings.mean())` | `print(np.nanmean(readings))` |
| All asks whether every value matches | `print((temps > 28).all())` | `print((temps > 28).any())` |

## What you write in this lecture

- `practice_m04_l01.py`: range, fraction, count, safe mean, missing (`value_range`, `fraction_above`, `count_hot`, `safe_mean`, `has_missing`)
- `test_m04_l01.py`: tests for the practice file (5 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
