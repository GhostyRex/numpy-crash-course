# Module 02, Lecture 03: Boolean masks

*NumPy in 7 Days · Day 2 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

A comparison makes a True/False mask that filters, counts and edits.

## Key ideas

- `a > 25` is a mask; `a[a > 25]` keeps the matching values.
- Combine masks with `&`, `|` and `~`, with brackets around each comparison.
- `a[mask] = value` edits only the matching elements.
- `mask.sum()` counts the True values.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `.copy()` | An independent copy, safe to change. | `b = a.copy()` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |

## Examples from the lecture

**A comparison makes a mask; the mask filters** (`example_m02_l03_01.py`)

```python
import numpy as np
a = np.array([10, 20, 30, 40, 50])
# Comparing an array tests every element: True or False.
print(a > 25)
# A mask inside the brackets keeps the True positions.
print(a[a > 25])
```

Output:

```text
[False False  True  True  True]
[30 40 50]
```

**Combining conditions with &, | and ~** (`example_m02_l03_02.py`)

```python
import numpy as np
x = np.array([1, 5, 9, 3, 7])
# Use & for and, | for or, ~ for not; bracket each test.
print(x[(x > 2) & (x < 8)])
print(x[(x < 2) | (x > 8)])
print(x[~(x > 2)])
```

Output:

```text
[5 3 7]
[1 9]
[1]
```

**Assigning through a mask, and counting with sum** (`example_m02_l03_03.py`)

```python
import numpy as np
y = np.array([3, -1, 4, -5])
# A mask left of = writes into those positions.
y[y < 0] = 0
print(y)
# Summing a mask counts its True values, 1 each.
print((y > 0).sum())
```

Output:

```text
[3 0 4 0]
2
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Python's and cannot combine whole arrays | `print(x[(x > 2) and (x < 8)])` | `print(x[(x > 2) & (x < 8)])` |
| & binds tighter than > | `print(x[x > 2 & x < 8])` | `print(x[(x > 2) & (x < 8)])` |
| > leaves out the boundary | `print((customers > 20).sum())` | `print((customers >= 20).sum())` |
| A second name is not a copy | `capped = prices` | `capped = prices.copy()` |

## What you write in this lecture

- `practice_m02_l03.py`: filter, range, safe clipping and counting (`above`, `in_range`, `clip_negatives`, `count_outside`)
- `test_m02_l03.py`: tests for the practice file (4 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
