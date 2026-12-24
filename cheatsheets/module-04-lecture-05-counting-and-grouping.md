# Module 04, Lecture 05: Counting and grouping

*NumPy in 7 Days · Day 4 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Count and group with `unique`, `bincount`, `histogram` and `digitize`.

## Key ideas

- `np.unique(a, return_counts=True)` gives each value and how often it appears.
- `np.bincount(hours, minlength=24)` counts whole numbers by position.
- `np.histogram(a, bins=edges)` counts values between edges: n bands need n+1 edges.
- `np.digitize(a, edges)` gives each value's band.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.unique` | Distinct values, optionally with their counts. | `np.unique(a, return_counts=True)` |
| ★ `np.bincount` | Count whole numbers by value; minlength fixes the length. | `np.bincount(hours, minlength=24)` |
| ★ `np.histogram` | Count values between bin edges. | `np.histogram(a, bins=[0, 20, 25, 35])` |
| ★ `np.digitize` | The band each value falls in, given the edges. | `np.digitize(a, [20, 25, 28])` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.random.default_rng` | A random generator; the same seed gives the same numbers. | `rng = np.random.default_rng(2024)` |
| `rng.normal()` | Random values from a bell curve with a mean and a spread. | `rng.normal(22.0, 3.0, size=(3, 7, 24))` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |

## Examples from the lecture

**Unique with counts** (`example_m04_l05_01.py`)

```python
import numpy as np
drinks = np.array(["cola", "juice", "cola",
                   "water", "cola"])
# np.unique() lists distinct values; return_counts counts them.
values, counts = np.unique(drinks,
                           return_counts=True)
print(values)
print(counts)
```

Output:

```text
['cola' 'juice' 'water']
[3 1 1]
```

**Bincount with minlength** (`example_m04_l05_02.py`)

```python
import numpy as np
alert_hours = np.array([1, 10, 10, 16, 22, 10])
# np.bincount() counts each whole number; minlength pads it.
per_hour = np.bincount(alert_hours, minlength=24)
print(len(per_hour))
print(per_hour[1], per_hour[10], per_hour[16])
```

Output:

```text
24
1 3 1
```

**Histogram and digitize** (`example_m04_l05_03.py`)

```python
import numpy as np
temps = np.array([14.2, 18.0, 21.5,
                  25.0, 29.1, 30.4])
bins = [10, 20, 25, 28, 35]
# np.histogram() counts the values between each pair of edges.
counts, edges = np.histogram(temps, bins=bins)
print(counts)
# np.digitize() gives the band each value falls in.
print(np.digitize(temps, [20, 25, 28]))
```

Output:

```text
[2 1 1 2]
[0 0 1 2 3 3]
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Unique without return_counts | `print(np.unique(fruit))` | `print(np.unique(fruit, return_counts=True)[1])` |
| Bincount stops at the largest value | `print(len(np.bincount(hours)))` | `print(len(np.bincount(hours, minlength=24)))` |
| Three edges make only two bands | `edges = [0, 12, 40]` | `edges = [0, 12, 40, 100]` |

## What you write in this lecture

- `practice_m04_l05.py`: counts by label, by hour, by band (`label_counts`, `alerts_per_hour`, `band_counts`)
- `test_m04_l05.py`: tests for the practice file (3 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
