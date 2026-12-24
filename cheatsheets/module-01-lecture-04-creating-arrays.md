# Module 01, Lecture 04: Creating arrays: zeros, full, arange, linspace and eye

*NumPy in 7 Days · Day 1 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Make arrays of a known shape with `zeros`, `ones`, `full`, `arange`, `linspace` and `eye`.

## Key ideas

- A shape is one tuple: `np.zeros((2, 3))`, not `np.zeros(2, 3)`.
- `np.arange(start, stop, step)` leaves out `stop`.
- `np.linspace(start, stop, num)` gives exactly `num` values and includes `stop`.
- `np.eye(n)` is the identity matrix.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.ones` | An array of ones with the given shape. | `np.ones((2, 3))` |
| ★ `np.full` | An array of one repeated value. | `np.full((2, 3), 7.5)` |
| ★ `np.eye` | The identity matrix: ones on the diagonal. | `np.eye(3)` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `np.linspace` | Exactly num values from start to stop, stop included. | `np.linspace(0, 1, 5)` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `.size` | The total number of elements. | `a.size` |
| `.dtype` | The element type. | `a.dtype` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |

## Examples from the lecture

**Filled arrays: zeros, ones and full** (`example_m01_l04_01.py`)

```python
import numpy as np
print(np.zeros((2, 3)))
# np.ones fills with ones; np.full fills with any value.
print(np.ones((2, 3)))
print(np.full((2, 3), 7.0))
```

Output:

```text
[[0. 0. 0.]
 [0. 0. 0.]]
[[1. 1. 1.]
 [1. 1. 1.]]
[[7. 7. 7.]
 [7. 7. 7.]]
```

**Arange: the stop is left out** (`example_m01_l04_02.py`)

```python
import numpy as np
print(np.arange(5))
# arange(start, stop, step) jumps by step; stop is left out.
print(np.arange(2, 10, 3))
print(np.arange(0, 1, 0.25))
```

Output:

```text
[0 1 2 3 4]
[2 5 8]
[0.   0.25 0.5  0.75]
```

**Linspace includes the stop; eye makes the identity matrix** (`example_m01_l04_03.py`)

```python
import numpy as np
# linspace includes its stop; arange leaves it out.
print(np.linspace(0, 1, 5))
# np.eye(n) makes an n by n identity matrix.
print(np.eye(3))
```

Output:

```text
[0.   0.25 0.5  0.75 1.  ]
[[1. 0. 0.]
 [0. 1. 0.]
 [0. 0. 1.]]
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| The shape must be one tuple | `plan = np.zeros(3, 3)` | `plan = np.zeros((3, 3))` |
| Arange leaves out its stop | `evens = np.arange(0, 20, 2)` | `evens = np.arange(0, 21, 2)` |
| The third argument is the count of points | `checkpoints = np.linspace(0, 1, 4)` | `checkpoints = np.linspace(0, 1, 5)` |
| A decimal step can include the stop | `prices = np.arange(1, 1.3, 0.1)` | `prices = np.linspace(1, 1.2, 3)` |

## What you write in this lecture

- `practice_m01_l04.py`: five creators, one line each (`zeros_3x3`, `sevens_2x2`, `evens_0_to_20`, `five_points`, `identity_4`)
- `test_m01_l04.py`: tests for the practice file (5 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
