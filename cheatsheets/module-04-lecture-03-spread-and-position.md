# Module 04, Lecture 03: Spread and position

*NumPy in 7 Days · Day 4 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Measure spread with percentiles and the standard deviation, and find where values are with `argmax` and `sort`.

## Key ideas

- `np.median`, `np.percentile(a, [25, 50, 75])`.
- `a.std()` divides by n; `a.std(ddof=1)` is the sample version.
- `argmax` gives a flat position; `np.unravel_index(i, a.shape)` turns it into coordinates.
- `np.sort` goes up: reverse with `[::-1]`. `np.argpartition` finds a top k without a full sort.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.median` | The middle value. | `np.median(a)` |
| ★ `np.percentile` | The value a given percent of the data falls below. | `np.percentile(a, [25, 50, 75])` |
| ★ `.std()` | The standard deviation; ddof=1 for a sample. | `a.std(ddof=1)` |
| ★ `.argmax()` | The flat position of the largest value. | `a.argmax()` |
| ★ `np.unravel_index` | Turn a flat position into coordinates. | `np.unravel_index(i, cube.shape)` |
| ★ `np.sort` | A sorted copy, smallest first. | `np.sort(a)[::-1]` |
| ★ `np.argsort` | The positions that would sort the array. | `np.argsort(a)` |
| ★ `np.argpartition` | Positions that put the k-th value in place, for a fast top k. | `np.argpartition(a, -3)[-3:]` |
| ★ `.argmin()` | The flat position of the smallest value. | `a.argmin()` |
| ★ `np.argmax` | The flat position of the largest value. | `np.argmax(cube)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.mean()` | The average, over everything or along an axis. | `cube.mean(axis=(1, 2))` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `.tolist()` | Plain Python lists with plain Python numbers. | `a.tolist()` |
| `np.testing.assert_allclose` | A test check that two arrays are close, with a clear failure message. | `np.testing.assert_allclose(a, b)` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |

## Examples from the lecture

**Median and percentiles** (`example_m04_l03_01.py`)

```python
import numpy as np
y = np.array([1, 2, 3, 4, 5])
# np.median() gives the middle value of the sorted data.
print(np.median(y))
# np.percentile(y, p) gives the value p percent fall below.
print(np.percentile(y, [25, 50, 75]))
```

Output:

```text
3.0
[2. 3. 4.]
```

**Population and sample standard deviation** (`example_m04_l03_02.py`)

```python
import numpy as np
z = np.array([2, 4, 4, 4, 5, 5, 7, 9])
# std() is the typical distance from the mean.
print(z.mean(), z.std())
# ddof=1 divides by n - 1: the sample version.
print(round(z.std(ddof=1), 4))
```

Output:

```text
5.0 2.0
2.1381
```

**Argmax and unravel_index** (`example_m04_l03_03.py`)

```python
import numpy as np
b = np.array([[3, 9, 2], [8, 1, 7]])
# argmax() gives the biggest value's position, as if flat.
print(b.argmax())
# np.unravel_index() turns a flat position into coordinates.
row, col = np.unravel_index(b.argmax(), b.shape)
print(int(row), int(col))
```

Output:

```text
1
0 1
```

**Sort, argsort, top values and argpartition** (`example_m04_l03_04.py`)

```python
import numpy as np
w = np.array([4, 9, 1, 7, 3])
# np.sort() gives a sorted copy; np.argsort() the positions.
print(np.sort(w), np.argsort(w))
print(np.sort(w)[::-1][:3])
# np.argpartition() finds the top places without a full sort.
top = np.argpartition(w, -3)[-3:]
# sorted() returns a sorted list; reverse=True starts high.
print(sorted(w[top].tolist(), reverse=True))
```

Output:

```text
[1 3 4 7 9] [2 4 0 3 1]
[9 7 4]
[9, 7, 4]
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Std divides by n by default | `print(round(heights.std(), 2))` | `print(round(heights.std(ddof=1), 2))` |
| Argmax gives a flat position | `print(grid.argmax())` | `print(*np.unravel_index(grid.argmax(), shape))` |
| Sort is smallest first | `print(np.sort(scores)[:2])` | `print(np.sort(scores)[::-1][:2])` |

## What you write in this lecture

- `practice_m04_l03.py`: quartiles, sample std, coordinates, top values, ranks (`quartiles`, `sample_std`, `where_is_max`, `top_three`, `rank_order`)
- `test_m04_l03.py`: tests for the practice file (5 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
