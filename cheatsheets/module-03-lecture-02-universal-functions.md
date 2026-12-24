# Module 03, Lecture 02: Universal functions

*NumPy in 7 Days · Day 3 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Universal functions like `np.sqrt`, `np.abs`, `np.round` and `np.maximum` work on every element.

## Key ideas

- Use the `np.` versions; `math.sqrt` can't take an array.
- `np.round` sends halves to the nearest even number: `np.round(2.5)` is `2.0`.
- Compare decimals with `np.isclose`, not `==`.
- Division by zero gives `inf` or `nan` with a warning; `np.errstate` can silence it on purpose.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.sqrt` | The square root of every element. | `np.sqrt(a)` |
| ★ `np.abs` | The absolute value of every element. | `np.abs(a)` |
| ★ `np.round` | Round every element; halves go to the nearest even number. | `np.round(a, 2)` |
| ★ `np.clip` | Limit every element to a range. | `np.clip(a, 0, 100)` |
| ★ `np.maximum` | The larger of two values, element by element. | `np.maximum(a, 0)` |
| ★ `np.isclose` | Element-wise equality with a tolerance, for decimals. | `np.isclose(0.1 + 0.2, 0.3)` |
| ★ `np.isnan` | True where a value is missing (nan). | `np.isnan(a)` |
| ★ `np.errstate` | Change how NumPy reports floating-point problems inside a with block. | `with np.errstate(divide="ignore"):` |
| ★ `np.testing.assert_allclose` | A test check that two arrays are close, with a clear failure message. | `np.testing.assert_allclose(a, b)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.max()` | The largest value. | `a.max()` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |

## Examples from the lecture

**Sqrt, abs, round and clip on whole arrays** (`example_m03_l02_01.py`)

```python
import numpy as np
# Universal functions like np.sqrt act on every element.
print(np.sqrt(np.array([1, 4, 9])))
# np.abs() gives each value's distance from zero.
print(np.abs(np.array([-3, 4])))
# np.round(x, 1) rounds to one decimal place.
print(np.round(np.array([1.26, 2.74]), 1))
# np.clip(x, low, high) forces each value into a range.
print(np.clip(np.array([-5, 5, 15]), 0, 10))
```

Output:

```text
[1. 2. 3.]
[3 4]
[1.3 2.7]
[ 0  5 10]
```

**Math.sqrt cannot take an array** (`example_m03_l02_02.py`)

```python
# math is Python's own maths module, for single numbers.
import math
import numpy as np
print(math.sqrt(np.array([1.0, 4.0])))
```

Output (the last line of the error):

```text
TypeError: only 0-dimensional arrays can be converted to Python scalars
```

**Round sends halves to the nearest even number; maximum versus max** (`example_m03_l02_03.py`)

```python
import numpy as np
halves = np.array([0.5, 1.5, 2.5, 3.5])
print(np.round(halves))
# np.maximum(a, b) keeps the bigger of each pair.
print(np.maximum(np.array([1, 5, 3]), 2))
print(np.array([1, 5, 3]).max())
```

Output:

```text
[0. 2. 2. 4.]
[2 5 3]
5
```

**Never compare decimals with ==; use isclose** (`example_m03_l02_04.py`)

```python
import numpy as np
print(0.1 + 0.2 == 0.3)
# np.isclose() compares decimals with a tiny tolerance.
print(np.isclose(0.1 + 0.2, 0.3))
```

Output:

```text
False
True
```

**Division by zero gives inf and nan, with a warning** (`example_m03_l02_05.py`)

```python
import numpy as np
ratios = np.array([1.0, 0.0, -1.0]) / 0
print(ratios)
# np.isnan() marks the not-a-number values.
print(np.isnan(ratios))
```

Output:

```text
[ inf  nan -inf]
[False  True False]
modules/03-operations-and-broadcasting/lectures/02-universal-functions/example_m03_l02_05.py:2: RuntimeWarning: divide by zero encountered in divide
  ratios = np.array([1.0, 0.0, -1.0]) / 0
modules/03-operations-and-broadcasting/lectures/02-universal-functions/example_m03_l02_05.py:2: RuntimeWarning: invalid value encountered in divide
  ratios = np.array([1.0, 0.0, -1.0]) / 0
```

**Errstate silences warnings inside one block** (`example_m03_l02_06.py`)

```python
import numpy as np
a = np.array([1.0, 2.0])
b = np.array([0.0, 4.0])
# np.errstate() changes warnings only inside the with block:
with np.errstate(divide="ignore"):
    print(a / b)
```

Output:

```text
[inf 0.5]
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Math.sqrt on an array | `print(math.sqrt(areas))` | `print(np.sqrt(areas))` |
| == on decimals | `print(total == 0.3)` | `print(np.isclose(total, 0.3))` |
| Max finds one biggest value; maximum compares element by element | `print(np.max(readings, 0))` | `print(np.maximum(readings, 0))` |
| Round goes to whole numbers | `print(np.round(sizes))` | `print(np.round(sizes * 2) / 2)` |

## What you write in this lecture

- `practice_m03_l02.py`: five functions built from universal functions (`hypotenuse`, `distance_from`, `round_to_half`, `cap_between`, `ratio_or_zero`)
- `test_m03_l02.py`: tests for the practice file, with warnings as failures (5 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
