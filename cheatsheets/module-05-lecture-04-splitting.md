# Module 05, Lecture 04: Splitting arrays

*NumPy in 7 Days · Day 5 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Split arrays into equal or unequal pieces, or at chosen positions.

## Key ideas

- `np.split(a, 3)` needs equal pieces; `np.array_split` allows unequal ones.
- `np.split(a, [2, 5])` cuts at positions 2 and 5, like slices.
- Pieces keep the axis they were cut along: a column is still `(n, 1)`.
- A train/test split is a seeded `permutation`, then a cut.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.split` | Split into equal pieces, or at given positions. | `np.split(a, [2, 5])` |
| ★ `np.array_split` | Split into pieces that may be unequal. | `np.array_split(a, 3)` |
| ★ `np.hsplit` | Split into columns. | `np.hsplit(m, 3)` |
| ★ `rng.permutation()` | A shuffled copy of an array, or of 0 to n-1. | `rng.permutation(10)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `.tolist()` | Plain Python lists with plain Python numbers. | `a.tolist()` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `np.random.default_rng` | A random generator; the same seed gives the same numbers. | `rng = np.random.default_rng(2024)` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |
| `np.concatenate` | Join arrays along an existing axis. | `np.concatenate([a, b])` |

## Examples from the lecture

**Split, array_split, and cut positions** (`example_m05_l04_01.py`)

```python
import numpy as np
x = np.arange(12)
# np.split(x, n) cuts x into n equal pieces, as a list.
print([p.tolist() for p in np.split(x, 3)])
ten = np.arange(10)
# np.array_split() allows pieces of unequal size.
print([len(p) for p in np.array_split(ten, 3)])
# A list of positions cuts the array like slices.
print([p.tolist() for p in np.split(ten, [2, 5])])
```

Output:

```text
[[0, 1, 2, 3], [4, 5, 6, 7], [8, 9, 10, 11]]
[4, 3, 3]
[[0, 1], [2, 3, 4], [5, 6, 7, 8, 9]]
```

**Split refuses an uneven division** (`example_m05_l04_02.py`)

```python
import numpy as np
ten = np.arange(10)
print(np.split(ten, 3))
```

Output (the last line of the error):

```text
ValueError: array split does not result in an equal division
```

**Pieces keep their axis; train and test split** (`example_m05_l04_03.py`)

```python
import numpy as np
grid = np.arange(12).reshape(3, 4)
# np.hsplit() splits a grid into column pieces.
print([p.shape for p in np.hsplit(grid, 4)][0])
# permutation(n) shuffles the numbers 0 to n - 1.
idx = np.random.default_rng(1).permutation(10)
train, test = np.split(idx, [8])
print(len(train), len(test))
print(sorted(idx.tolist()) == list(range(10)))
```

Output:

```text
(3, 1)
8 2
True
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Split needs equal pieces | `plates = np.split(cookies, 3)` | `plates = np.array_split(cookies, 3)` |
| Split pieces keep their axis | `print(first.shape)` | `print(first[:, 0].shape)` |
| The cut position is where the second piece starts | `weekdays, weekend = np.split(week, [4])` | `weekdays, weekend = np.split(week, [5])` |

## What you write in this lecture

- `practice_m05_l04.py`: five splitting functions (`split_equal`, `split_uneven`, `cut_at`, `columns_of`, `train_test_split`)
- `test_m05_l04.py`: tests for the practice file (5 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
