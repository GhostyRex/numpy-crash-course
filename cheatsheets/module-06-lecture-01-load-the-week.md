# Module 06, Lecture 01: Capstone: the greenhouse week from a file

*NumPy in 7 Days · Day 6 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Write and read the greenhouse week as a CSV file, and keep exact copies with `np.save`.

## Key ideas

- `np.savetxt(path, table, delimiter=",", fmt="%.2f")` writes a 2D table.
- `np.loadtxt` reads a clean file; `np.genfromtxt` turns empty fields into `nan`.
- A CSV file is flat: `reshape` rebuilds the cube after loading.
- `np.save` and `np.load` keep shape, dtype and every digit in a `.npy` file.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.savetxt` | Write a 1D or 2D array to a text file such as a CSV file. | `np.savetxt(path, t, delimiter=",", fmt="%.2f")` |
| ★ `np.loadtxt` | Read a clean text file into an array. | `np.loadtxt(path, delimiter=",")` |
| ★ `np.genfromtxt` | Read a text file; empty fields become nan. | `np.genfromtxt(path, delimiter=",")` |
| ★ `np.save` | Write an array to a .npy file, exactly. | `np.save(path, a)` |
| ★ `np.load` | Read an array from a .npy file. | `np.load(path)` |
| ★ `rng.choice()` | Pick values at random from an array or from 0 to n-1. | `rng.choice(504, size=12, replace=False)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.random.default_rng` | A random generator; the same seed gives the same numbers. | `rng = np.random.default_rng(2024)` |
| `rng.normal()` | Random values from a bell curve with a mean and a spread. | `rng.normal(22.0, 3.0, size=(3, 7, 24))` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |
| `.size` | The total number of elements. | `a.size` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `np.nan` | Not a number: NumPy's marker for a missing decimal value. | `np.array([1.0, np.nan])` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `np.isnan` | True where a value is missing (nan). | `np.isnan(a)` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `np.testing.assert_allclose` | A test check that two arrays are close, with a clear failure message. | `np.testing.assert_allclose(a, b)` |

## Examples from the lecture

**Savetxt and loadtxt** (`example_m06_l01_01.py`)

```python
import numpy as np
# pathlib's Path builds file paths that work on any system.
from pathlib import Path
# __file__ is this script's path; .parent is its folder.
here = Path(__file__).parent
# / joins a folder and a file name into one path.
prices = here / "prices.csv"
table = np.array([[20.5, 21.0], [19.25, 22.75]])
# np.savetxt() writes a table as text; fmt sets the decimals.
np.savetxt(prices, table, delimiter=",",
           fmt="%.2f")
# read_text() reads a whole file as one string.
print(prices.read_text())
# np.loadtxt() reads a text table back into an array.
print(np.loadtxt(prices, delimiter=","))
```

Output:

```text
20.50,21.00
19.25,22.75
[[20.5  21.  ]
 [19.25 22.75]]
```

**Genfromtxt turns empty fields into nan** (`example_m06_l01_02.py`)

```python
import numpy as np
from pathlib import Path
gaps = Path(__file__).parent / "gaps.csv"
# write_text() writes one string into a file.
gaps.write_text("20.5,21.0\n19.0,\n")
# np.genfromtxt() is a reader that copes with empty fields.
print(np.genfromtxt(gaps, delimiter=","))
```

Output:

```text
[[20.5 21. ]
 [19.   nan]]
```

**Np.save and np.load keep shape and exact values** (`example_m06_l01_03.py`)

```python
import numpy as np
from pathlib import Path
rng = np.random.default_rng(1)
week = rng.normal(22, 3, size=(3, 7, 24))
saved = Path(__file__).parent / "week.npy"
# np.save() writes a .npy file; np.load() reads it.
np.save(saved, week)
back = np.load(saved)
print(back.shape, np.array_equal(back, week))
```

Output:

```text
(3, 7, 24) True
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| A CSV file loads as a flat table | `print(back.shape)` | `print(back.reshape(2, 2, 3).shape)` |
| Loadtxt refuses empty fields | `table = np.loadtxt(path, delimiter=",")` | `table = np.genfromtxt(path, delimiter=",")` |

## What you write in this lecture

- `capstone/control_center_data.py`: the week's constants, the simulated logger, CSV save and load (`generate_readings`, `simulate_logger_week`, `save_week_csv`, `load_week_csv`, `generate_week`)
- `capstone/test_control_center_data.py`: tests for the data stage (3 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
