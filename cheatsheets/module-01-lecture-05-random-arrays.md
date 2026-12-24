# Module 01, Lecture 05: Random arrays and reproducibility

*NumPy in 7 Days · Day 1 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Use a seeded generator so random data is the same on every run, then build the greenhouse week.

## Key ideas

- `rng = np.random.default_rng(2024)` makes a repeatable generator.
- `rng.normal(mean, spread, size=shape)` and `rng.integers(low, high, size)`.
- The same seed gives the same numbers; a new generator restarts the sequence.
- The greenhouse week is `rng.normal(22.0, 3.0, size=(3, 7, 24))`: sensors, days, hours.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.random.default_rng` | A random generator; the same seed gives the same numbers. | `rng = np.random.default_rng(2024)` |
| ★ `rng.integers()` | Random whole numbers from low up to, not including, high. | `rng.integers(0, 10, size=5)` |
| ★ `rng.normal()` | Random values from a bell curve with a mean and a spread. | `rng.normal(22.0, 3.0, size=(3, 7, 24))` |
| ★ `np.random.Generator` | The type of a random generator, for checks and tests. | `isinstance(rng, np.random.Generator)` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `.dtype` | The element type. | `a.dtype` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.size` | The total number of elements. | `a.size` |

## Examples from the lecture

**A seeded generator rolls a die** (`example_m01_l05_01.py`)

```python
import numpy as np
# default_rng(seed) makes a generator; a seed repeats it.
rng = np.random.default_rng(42)
# integers(low, high) leaves out high, like arange's stop.
print(rng.integers(1, 7, size=5))
```

Output:

```text
[1 5 4 3 3]
```

**Same seed, same numbers** (`example_m01_l05_02.py`)

```python
import numpy as np
rng_a = np.random.default_rng(42)
rng_b = np.random.default_rng(42)
a = rng_a.integers(1, 7, size=5)
b = rng_b.integers(1, 7, size=5)
print(np.array_equal(a, b))
```

Output:

```text
True
```

**Normal: bell-curve temperatures with a shape** (`example_m01_l05_03.py`)

```python
import numpy as np
rng = np.random.default_rng(42)
# normal(mean, spread, size) draws bell-curve numbers.
temps = rng.normal(22, 3, size=(3, 4))
print(temps.shape)
print(str(temps.dtype))
```

Output:

```text
(3, 4)
float64
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| A new generator for every roll repeats the first number | `rolls = [np.random.default_rng(42).integers(1, 7)` | `rolls = [rng.integers(1, 7)` |
| Without a seed every run is different | `a = np.random.default_rng().random(3)`<br>`b = np.random.default_rng().random(3)` | `a = np.random.default_rng(7).random(3)`<br>`b = np.random.default_rng(7).random(3)` |

## What you write in this lecture

- `greenhouse_data.py`: the greenhouse week used until the final capstone (`generate_readings`)
- `practice_m01_l05.py`: a generator, inclusive scores, and a random matrix (`make_rng`, `random_scores`, `random_matrix`)
- `test_m01_l05.py`: tests for the practice file and the greenhouse week (4 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
