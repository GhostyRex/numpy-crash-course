# Module 06, Lecture 04: Capstone stage 3: count and locate the alerts

*NumPy in 7 Days · Day 6 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Count readings above the limit per sensor and list exactly where each one happened.

## Key ideas

- `(clean > limit).sum(axis=(1, 2))` counts alerts per sensor.
- `np.argwhere(clean > limit)` gives one (sensor, day, hour) row per alert.
- Turn values into plain `int` and `float` for a clean log.
- The limit is strict: exactly 28.0 is not an alert.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.argwhere` | The coordinates of every true value, one row each. | `np.argwhere(a > 28)` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `.ravel()` | A flat version, a view when possible. | `m.ravel()` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `.tolist()` | Plain Python lists with plain Python numbers. | `a.tolist()` |

## Examples from the lecture

**Argwhere gives coordinates** (`example_m06_l04_01.py`)

```python
import numpy as np
grid = np.array([[21, 29], [30, 25]])
print(np.argwhere(grid > 28))
```

Output:

```text
[[0 1]
 [1 0]]
```

**Counting alerts per sensor** (`example_m06_l04_02.py`)

```python
import numpy as np
cube = np.array([[[27, 29], [31, 20]],
                 [[22, 23], [24, 29]]])
hot = cube > 28
print(hot.sum(axis=(1, 2)), int(hot.sum()))
```

Output:

```text
[2 1] 3
```

**An alert log as plain tuples** (`example_m06_l04_03.py`)

```python
import numpy as np
grid = np.array([[21.5, 29.25], [30.0, 25.0]])
hits = []
# for r, c in ... unpacks each row into two names:
for r, c in np.argwhere(grid > 28):
    temp = float(grid[r, c])
    hits.append((int(r), int(c), temp))
print(hits)
```

Output:

```text
[(0, 1, 29.25), (1, 0, 30.0)]
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Greater-or-equal counts the limit itself | `print((temps >= 28.0).sum())` | `print((temps > 28.0).sum())` |
| Where gives rows and columns separately | `print(np.where(grid > 28)[0])` | `print(np.argwhere(grid > 28)[0])` |

## What you write in this lecture

- `capstone/alerts.py`: stage 3: alert counts and the alert log (`alert_counts`, `alert_log`)
- `capstone/test_alerts.py`: tests for stage 3 (`clean_week`, `test_counts_and_log_agree`, `test_every_alert_is_real`, `test_tiny_cube`)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
