# Module 05, Lecture 03: Joining arrays

*NumPy in 7 Days · Day 5 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

`concatenate` joins along an existing axis; `stack` adds a new one.

## Key ideas

- Both take a list: `np.concatenate([a, b])`.
- Every dimension except the joining one must match.
- Joining always copies and promotes types (int and float give float).
- Collect pieces in a list and join once, not inside a loop.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.concatenate` | Join arrays along an existing axis. | `np.concatenate([a, b])` |
| ★ `np.stack` | Join arrays along a new axis. | `np.stack([a, b], axis=1)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `.dtype` | The element type. | `a.dtype` |
| `np.ones` | An array of ones with the given shape. | `np.ones((2, 3))` |
| `np.newaxis` | Adds a length-1 axis, e.g. to turn a vector into a column. | `v[:, np.newaxis]` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |
| `np.full` | An array of one repeated value. | `np.full((2, 3), 7.5)` |

## Examples from the lecture

**Concatenate versus stack** (`example_m05_l03_01.py`)

```python
import numpy as np
a = np.array([1, 2, 3])
b = np.array([10, 20, 30])
# np.concatenate() joins a list of arrays end to end.
print(np.concatenate([a, b]))
# np.stack() joins them along a brand new axis.
print(np.stack([a, b]).shape)
print(np.stack([a, b], axis=1).shape)
```

Output:

```text
[ 1  2  3 10 20 30]
(2, 3)
(3, 2)
```

**Mismatched dimensions raise an error** (`example_m05_l03_02.py`)

```python
import numpy as np
top = np.zeros((2, 3))
bottom = np.zeros((2, 4))
print(np.concatenate([top, bottom]))
```

Output (the last line of the error):

```text
ValueError: all the input array dimensions except for the concatenation axis must match exactly, but along dimension 1, the array at index 0 has size 3 and the array at index 1 has size 4
```

**Type promotion, and stacking sensor files** (`example_m05_l03_03.py`)

```python
import numpy as np
whole = np.array([1, 2])
half = np.array([3.5])
mixed = np.concatenate([whole, half])
print(mixed.dtype)
files = [np.zeros((7, 24)) for _ in range(3)]
print(np.stack(files).shape)
```

Output:

```text
float64
(3, 7, 24)
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Concatenate takes a list of arrays | `print(np.concatenate(week1, week2))` | `print(np.concatenate([week1, week2]))` |
| Concatenate joins end to end | `print(np.concatenate([s0, s1]).shape)` | `print(np.stack([s0, s1]).shape)` |
| The totals have one dimension too few | `totals = np.array([3.0, 3.0])` | `totals = np.array([3.0, 3.0])[:, np.newaxis]` |

## What you write in this lecture

- `practice_m05_l03.py`: five joins (`add_rows`, `add_column`, `stack_sensors`, `stack_as_columns`, `join_all`)
- `test_m05_l03.py`: tests for the practice file (5 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
