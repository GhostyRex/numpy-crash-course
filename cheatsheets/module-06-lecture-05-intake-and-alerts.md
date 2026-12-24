# Module 06, Lecture 05: Capstone: the intake and alert pipeline

*NumPy in 7 Days · Day 6 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Join the stages into one pipeline and check it against slow, obvious loops.

## Key ideas

- A pipeline function returns every result in one dictionary.
- A slow loop over `tolist()` values is a trustworthy answer key for tests.
- `b = a` gives a second name for the same array; use `.copy()` to keep the raw data.
- `python -m pytest capstone` runs every capstone test at once.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| `np.random.default_rng` | A random generator; the same seed gives the same numbers. | `rng = np.random.default_rng(2024)` |
| `rng.normal()` | Random values from a bell curve with a mean and a spread. | `rng.normal(22.0, 3.0, size=(3, 7, 24))` |
| `.tolist()` | Plain Python lists with plain Python numbers. | `a.tolist()` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.nan` | Not a number: NumPy's marker for a missing decimal value. | `np.array([1.0, np.nan])` |
| `.copy()` | An independent copy, safe to change. | `b = a.copy()` |
| `np.isnan` | True where a value is missing (nan). | `np.isnan(a)` |
| `.argmax()` | The flat position of the largest value. | `a.argmax()` |
| `np.testing.assert_allclose` | A test check that two arrays are close, with a clear failure message. | `np.testing.assert_allclose(a, b)` |

## Examples from the lecture

**A slow loop as an answer key** (`example_m06_l05_01.py`)

```python
import numpy as np
rng = np.random.default_rng(5)
week = rng.normal(22, 3, size=(3, 7, 24))
loop_count = 0
for sensor in week.tolist():
    for day in sensor:
        for t in day:
            if t > 28:
                loop_count += 1
same = loop_count == int((week > 28).sum())
print(loop_count, same)
```

Output:

```text
8 True
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Two names for one array | `filled = week` | `filled = week.copy()` |

## What you write in this lecture

- `capstone/reference_loops.py`: slow loops: the answer key (`fill_dropouts_loop`, `alert_log_loop`)
- `capstone/intake_and_alerts.py`: the Day 6 pipeline in one function (`run_intake`)
- `capstone/test_intake_and_alerts.py`: the pipeline against the answer key (3 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
