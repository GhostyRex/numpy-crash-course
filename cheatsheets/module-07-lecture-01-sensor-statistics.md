# Module 07, Lecture 01: Capstone stage 4: sensor statistics

*NumPy in 7 Days · Day 7 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

One statistic per sensor, limits from the data, the hottest reading, and z-scores.

## Key ideas

- `clean.mean(axis=(1, 2))` and `clean.std(axis=(1, 2))`: one per sensor.
- `np.percentile(clean, [2.5, 97.5])` gives data-driven limits.
- `np.unravel_index(np.argmax(clean), clean.shape)` finds the hottest reading.
- Standardizing per sensor needs `keepdims=True`.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `.mean()` | The average, over everything or along an axis. | `cube.mean(axis=(1, 2))` |
| `np.percentile` | The value a given percent of the data falls below. | `np.percentile(a, [25, 50, 75])` |
| `np.round` | Round every element; halves go to the nearest even number. | `np.round(a, 2)` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |
| `np.argmax` | The flat position of the largest value. | `np.argmax(cube)` |
| `np.unravel_index` | Turn a flat position into coordinates. | `np.unravel_index(i, cube.shape)` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `.std()` | The standard deviation; ddof=1 for a sample. | `a.std(ddof=1)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.random.default_rng` | A random generator; the same seed gives the same numbers. | `rng = np.random.default_rng(2024)` |
| `rng.normal()` | Random values from a bell curve with a mean and a spread. | `rng.normal(22.0, 3.0, size=(3, 7, 24))` |
| `np.allclose` | True if all elements are close. | `np.allclose(a, b)` |

## Examples from the lecture

**Per-sensor means and percentile limits** (`example_m07_l01_01.py`)

```python
import numpy as np
cube = np.arange(12.0).reshape(2, 2, 3)
print(cube.mean(axis=(1, 2)))
limits = np.percentile(cube, [2.5, 97.5])
print(np.round(limits, 3))
```

Output:

```text
[2.5 8.5]
[ 0.275 10.725]
```

**The hottest reading's coordinates** (`example_m07_l01_02.py`)

```python
import numpy as np
cube = np.zeros((3, 7, 24))
cube[2, 4, 13] = 35.0
flat = np.argmax(cube)
print(flat)
print(*np.unravel_index(flat, cube.shape))
```

Output:

```text
445
2 4 13
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Axis 0 collapsed the sensors | `print(cube.std(axis=0).shape)` | `print(cube.std(axis=(1, 2)).shape)` |
| The means lined up with the hours | `means = cube.mean(axis=(1, 2))` | `means = cube.mean(axis=(1, 2), keepdims=True)` |

## What you write in this lecture

- `capstone/sensor_stats.py`: stage 4: means, spreads, hottest reading, limits, z-scores (`sensor_means_and_spreads`, `hottest_reading`, `data_driven_limits`, `standardize_per_sensor`)
- `capstone/test_sensor_stats.py`: tests for stage 4 (4 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
