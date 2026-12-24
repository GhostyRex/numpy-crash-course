# Module 06, Lecture 03: Capstone stage 2: calibrate and remove the sun

*NumPy in 7 Days · Day 6 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Apply one offset per sensor and remove the sun's effect hour by hour, with broadcasting.

## Key ideas

- Per-sensor values need two new axes: `offsets[:, np.newaxis, np.newaxis]`.
- An hourly profile of 24 values already lines up with the last axis.
- `np.maximum(0, np.sin(...))` makes a daytime-only curve.
- On equal sizes a wrong broadcast raises no error: check a cell.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.sin` | The sine of every element, in radians. | `np.sin(np.pi * x / 12)` |
| ★ `np.pi` | The constant pi. | `np.sin(np.pi / 2)` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.newaxis` | Adds a length-1 axis, e.g. to turn a vector into a column. | `v[:, np.newaxis]` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `np.maximum` | The larger of two values, element by element. | `np.maximum(a, 0)` |
| `np.round` | Round every element; halves go to the nearest even number. | `np.round(a, 2)` |
| `np.full` | An array of one repeated value. | `np.full((2, 3), 7.5)` |
| `np.linspace` | Exactly num values from start to stop, stop included. | `np.linspace(0, 1, 5)` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `.max()` | The largest value. | `a.max()` |
| `np.testing.assert_allclose` | A test check that two arrays are close, with a clear failure message. | `np.testing.assert_allclose(a, b)` |

## Examples from the lecture

**Per-sensor offsets with newaxis** (`example_m06_l03_01.py`)

```python
import numpy as np
cube = np.zeros((3, 2, 4))
offsets = np.array([0.4, -0.6, 1.1])
column = offsets[:, np.newaxis, np.newaxis]
corrected = cube + column
print(corrected.shape)
print(corrected[:, 1, 3])
```

Output:

```text
(3, 2, 4)
[ 0.4 -0.6  1.1]
```

**A daily sun profile with sin and maximum** (`example_m06_l03_02.py`)

```python
import numpy as np
hours = np.arange(24)
# np.sin() makes a wave; np.pi is the number pi.
wave = np.sin(np.pi * (hours - 6) / 12)
profile = 1.5 * np.maximum(0.0, wave)
print(np.round(profile[[0, 6, 9, 12, 18]], 2))
```

Output:

```text
[0.   0.   1.06 1.5  0.  ]
```

**An hourly profile broadcasts along the last axis** (`example_m06_l03_03.py`)

```python
import numpy as np
cube = np.full((3, 7, 24), 25.0)
profile = np.linspace(0, 2.3, 24)
clean = cube - profile
print(clean.shape, clean[2, 6, 23])
```

Output:

```text
(3, 7, 24) 22.7
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| The offsets lined up with the hours | `fixed = cube + offsets` | `fixed = cube + offsets[:, np.newaxis, np.newaxis]` |
| With three hours, the wrong broadcast raises no error | `fixed = cube + offsets` | `fixed = cube + offsets[:, np.newaxis, np.newaxis]` |

## What you write in this lecture

- `capstone/correction.py`: stage 2: calibration offsets and the sun profile (`solar_bias_profile`, `clean_readings`)
- `capstone/test_correction.py`: tests for stage 2 (4 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
