# Module 01, Lecture 02: The ndarray: shape, ndim and size

*NumPy in 7 Days · Day 1 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Every array has a shape, a number of dimensions, a size and one dtype.

## Key ideas

- `a.shape` is a tuple read from the outside in, e.g. `(3, 7, 24)`.
- `a.ndim` is the number of dimensions, `a.size` the number of elements.
- `len(a)` counts only the first dimension.
- An array is always a full rectangle: ragged lists don't make a 2D array.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `.shape` | The size of each axis, as a tuple. | `a.shape` |
| ★ `.ndim` | The number of axes. | `a.ndim` |
| ★ `.size` | The total number of elements. | `a.size` |
| ★ `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |

## Examples from the lecture

**A 1D array and its type** (`example_m01_l02_01.py`)

```python
import numpy as np
a = np.array([10, 20, 30])
print(a)
# type() tells you what kind of object a value is.
print(type(a))
```

Output:

```text
[10 20 30]
<class 'numpy.ndarray'>
```

**A 2D array: two rows, three columns** (`example_m01_l02_02.py`)

```python
import numpy as np
# A list of rows makes a 2D array: a grid.
m = np.array([[1, 2, 3],
              [4, 5, 6]])
print(m)
```

Output:

```text
[[1 2 3]
 [4 5 6]]
```

**Shape, ndim, size and the len trap** (`example_m01_l02_03.py`)

```python
import numpy as np
m = np.array([[1, 2, 3], [4, 5, 6]])
# shape gives the length along each dimension.
print(m.shape)
# ndim counts the dimensions.
print(m.ndim)
# size counts every element in the array.
print(m.size)
# len() counts only the first dimension: the rows.
print(len(m))
```

Output:

```text
(2, 3)
2
6
2
```

**One type per array: numbers become decimals, or everything becomes text** (`example_m01_l02_04.py`)

```python
import numpy as np
# An array holds one type, so NumPy converts mixed values.
print(np.array([1, 2.5]))
print(np.array([1, 2.5, "a"]))
```

Output:

```text
[1.  2.5]
['1' '2.5' 'a']
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Len counts only the rows | `print(len(planner))` | `print(planner.size)` |
| Rows of different lengths | `shelves = np.array([[1, 2], [3]])` | `shelves = np.array([[1, 2], [3, 4]])` |
| One string turns the whole array into text | `temps = np.array([20, 21, "22"])` | `temps = np.array([20, 21, 22])` |

## What you write in this lecture

- `practice_m01_l02.py`: build a matrix, describe any array, test for a square (`make_matrix`, `describe`, `is_square`)
- `test_m01_l02.py`: tests for the practice file (3 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
