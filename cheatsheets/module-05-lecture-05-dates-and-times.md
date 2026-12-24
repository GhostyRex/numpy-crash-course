# Module 05, Lecture 05: Dates and times

*NumPy in 7 Days · Day 5 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

`datetime64` stores moments, `timedelta64` stores durations, and both work with arrays.

## Key ideas

- `np.datetime64("2026-06-01T00")` is a moment with hour precision.
- Moment plus `np.timedelta64(30, "h")` is another moment.
- `np.arange(start, stop, np.timedelta64(1, "h"))` makes hourly timestamps.
- Divide a duration by `np.timedelta64(1, "h")` to get a number of hours.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.datetime64` | A date and time, with a chosen precision. | `np.datetime64("2026-06-01T00")` |
| ★ `np.timedelta64` | A length of time. | `np.timedelta64(30, "h")` |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.astype()` | A converted copy with another dtype. | `a.astype(np.float32)` |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` |
| `.shape` | The size of each axis, as a tuple. | `a.shape` |

## Examples from the lecture

**Datetime64, timedelta64 and an hourly arange** (`example_m05_l05_01.py`)

```python
import numpy as np
# np.datetime64 is a moment in time, here to the hour.
start = np.datetime64("2026-06-01T00")
# np.timedelta64 is a duration: 30 hours here.
print(start + np.timedelta64(30, "h"))
hour = np.timedelta64(1, "h")
# arange works on dates too, stepping by a duration.
print(np.arange(start, start + 3 * hour, hour))
```

Output:

```text
2026-06-02T06
['2026-06-01T00' '2026-06-01T01' '2026-06-01T02']
```

**Dates from timestamps, and hours between them** (`example_m05_l05_02.py`)

```python
import numpy as np
times = ["2026-06-01T23", "2026-06-02T05"]
stamps = np.array(times, dtype="datetime64[h]")
# astype("datetime64[D]") keeps only the date.
print(stamps.astype("datetime64[D]"))
gap = stamps[1] - stamps[0]
# Dividing a duration by one hour turns it into a number.
print(gap / np.timedelta64(1, "h"))
```

Output:

```text
['2026-06-01' '2026-06-02']
6.0
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| A difference is a duration, not a number | `print(arrived - left)` | `print((arrived - left) / np.timedelta64(1, "h"))` |
| The shape was reversed | `week = hours.reshape(24, 7)` | `week = hours.reshape(7, 24)` |

## What you write in this lecture

- `practice_m05_l05.py`: timestamps, the week axis, hours between (`hourly_timestamps`, `week_axis`, `hours_between`)
- `test_m05_l05.py`: tests for the practice file (3 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
