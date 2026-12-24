# Module 07, Lecture 03: Capstone: the analysis and report

*NumPy in 7 Days · Day 7 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Build the full report in one dictionary and let it check itself.

## Key ideas

- `build_report` runs every stage and stores each result under a name.
- Consistency checks recount the alerts in every layout, look for gaps and rebuild the cube.
- `a == b == c` checks that several values all agree.
- A method without brackets is never called: `.any` versus `.any()`.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `.any()` | True if at least one value is true. | `(a > 28).any()` |
| `np.isnan` | True where a value is missing (nan). | `np.isnan(a)` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |
| `.tolist()` | Plain Python lists with plain Python numbers. | `a.tolist()` |
| `np.round` | Round every element; halves go to the nearest even number. | `np.round(a, 2)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.max()` | The largest value. | `a.max()` |

## Examples from the lecture

**Chained equality and all** (`example_m07_l03_01.py`)

```python
counts = [5, 2, 8]
log_length = 15
table_hits = 15
print(sum(counts) == log_length == table_hits)
checks = {"agree": True, "complete": True}
# all() is True only when every value is True.
print(all(checks.values()))
```

Output:

```text
True
True
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| A method without brackets is never called | `print(not np.isnan(clean).any)` | `print(not np.isnan(clean).any())` |

## What you write in this lecture

- `capstone/analysis_and_report.py`: the full report with its consistency checks (`build_report`, `consistency_checks`, `main`)
- `capstone/test_analysis_and_report.py`: tests for the full report (`report`, `test_all_checks_pass`, `test_hottest_is_the_maximum`, `test_main_prints_the_report`)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
