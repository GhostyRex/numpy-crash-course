# Module 02, Lecture 05: Search and membership

*NumPy in 7 Days · Day 2 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Test membership with `np.isin` and find positions in sorted data with `np.searchsorted`.

## Key ideas

- `np.isin(hours, [6, 12, 18])` marks the watched hours.
- `np.searchsorted(edges, value)` gives the band a value falls in; the edges must be sorted.
- A value exactly on an edge goes left by default; use `side="right"` to put it in the upper band.
- Both return arrays, so they combine with masks and indexing.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.isin` | True where a value is in a given list. | `np.isin(hours, [6, 12, 18])` |
| ★ `np.searchsorted` | Where values would go in a sorted array, to keep it sorted. | `np.searchsorted(edges, x, side="right")` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |

## Examples from the lecture

**Isin: membership as a mask** (`example_m02_l05_01.py`)

```python
import numpy as np
hours = np.array([0, 6, 12, 18, 23])
watched = [6, 12]
# np.isin(a, b) asks, for each element of a: is it in b?
print(np.isin(hours, watched))
print(hours[np.isin(hours, watched)])
```

Output:

```text
[False  True  True False False]
[ 6 12]
```

**Searchsorted: which band each value falls in** (`example_m02_l05_02.py`)

```python
import numpy as np
edges = np.array([15.0, 20.0, 25.0, 28.0])
temps = np.array([14.2, 18.0, 25.0, 29.1])
# searchsorted(edges, v) gives the band each v falls in.
print(np.searchsorted(edges, temps))
# side= decides where a value exactly on an edge goes.
print(np.searchsorted(edges, temps, side="right"))
```

Output:

```text
[0 1 2 4]
[0 1 3 4]
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Isin's first argument decides the shape | `print(np.isin(watched, hours))` | `print(np.isin(hours, watched))` |
| A value on an edge goes below it by default | `print(np.searchsorted(edges, 25.0))` | `print(np.searchsorted(edges, 25.0, side="right"))` |
| Searchsorted needs sorted edges | `edges = np.array([25.0, 15.0, 20.0])` | `edges = np.array([15.0, 20.0, 25.0])` |

## What you write in this lecture

- `practice_m02_l05.py`: membership and bands (`readings_at_hours`, `band_index`, `count_watched`)
- `test_m02_l05.py`: tests for the practice file (3 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
