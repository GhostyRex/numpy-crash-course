# Module 07, Lecture 04: The app: service and views

*NumPy in 7 Days · Day 7 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

The app asks the pipeline for the report and only formats it.

## Key ideas

- `app/application.py` is the only file that reaches the capstone, via one `sys.path.insert`.
- Views take an `emit` function: `print` normally, `lines.append` in tests.
- Round arrays with `np.round` before formatting; `:.1f` works only on one number.
- Keep NumPy work in the pipeline, not in the app.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `.tolist()` | Plain Python lists with plain Python numbers. | `a.tolist()` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.round` | Round every element; halves go to the nearest even number. | `np.round(a, 2)` |

## Examples from the lecture

**Passing a function as an argument** (`example_m07_l04_01.py`)

```python
lines = []
# A function can be an argument; emit defaults to print:
def greet(name, emit=print):
    """Send a greeting for name to emit."""
    emit(f"Hello, {name}")
greet("Ada")
greet("Lin", emit=lines.append)
print(lines)
```

Output:

```text
Hello, Ada
['Hello, Lin']
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| A format code for one number used on an array | `print(f"Means: {means:.1f}")` | `print(f"Means: {np.round(means, 1)}")` |

## What you write in this lecture

- `app/application.py`: the only bridge from the app to the pipeline (`create_report`)
- `app/views.py`: text views for the weekly report, the alert log and one reading (`render_weekly_report`, `render_alert_log`, `render_reading`)
- `app/test_views.py`: tests for the views (`report`, `test_weekly_report`, `test_alert_log`, `test_hottest_reading_is_an_alert`)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
