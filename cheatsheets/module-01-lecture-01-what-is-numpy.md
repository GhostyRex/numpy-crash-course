# Module 01, Lecture 01: What NumPy is and why it exists

*NumPy in 7 Days · Day 1 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

An array stores values of one type side by side, so one operation works on every element at once.

## Key ideas

- A Python list holds separate objects; `list * 2` repeats the list.
- An array does element-wise maths: `np.array([1, 2]) * 2` gives `[2 4]`.
- Doing one operation on a whole array is called vectorization, and it is much faster than a loop.
- `np.arange(n)` counts from 0 and leaves out `n`.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `np.__version__` | The installed NumPy version, as text. | `np.__version__` |

## Examples from the lecture

**List versus array: the same squares, two ways** (`example_m01_l01_01.py`)

```python
import numpy as np
readings_list = [18.5, 19.0, 20.25]
# A list comprehension builds a new list, value by value.
list_squares = [v * v for v in readings_list]
readings = np.array(readings_list)
# Two arrays multiply element by element.
array_squares = readings * readings
print("Python list result:", list_squares)
print("NumPy array result:", array_squares)
```

Output:

```text
Python list result: [342.25, 361.0, 410.0625]
NumPy array result: [342.25   361.     410.0625]
```

**Np.arange counts from zero, and sum adds the squares** (`example_m01_l01_02.py`)

```python
import numpy as np
# np.arange(n) counts from 0 up to n, leaving n out.
hours = np.arange(5)
print(hours)
print(hours * hours)
print((hours * hours).sum())
```

Output:

```text
[0 1 2 3 4]
[ 0  1  4  9 16]
30
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| A list repeated instead of doubled | `prices = [2, 3, 5]` | `prices = np.array([2, 3, 5])` |
| A power on a plain list | `sides = [1.5, 2.0, 2.5]` | `sides = np.array([1.5, 2.0, 2.5])` |

## What you write in this lecture

- `practice_m01_l01.py`: version, and sum of squares with a list and with NumPy (`numpy_version`, `sum_of_squares_list`, `sum_of_squares_numpy`)
- `test_m01_l01.py`: tests for the practice file, including a speed test (`test_numpy_version_is_the_installed_one`, `test_small_case`, `test_list_and_numpy_agree`, `best_time`, `test_numpy_is_at_least_5x_faster`)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
