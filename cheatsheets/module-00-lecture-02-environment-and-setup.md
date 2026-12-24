# Module 00, Lecture 02: Environment and setup

*NumPy in 7 Days · Day 0 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Set up the course environment once, activate it in every new terminal, and import NumPy as `np`.

## Key ideas

- Every command in the course is bash: on Windows, run it in WSL's Ubuntu terminal; on Ubuntu, in your normal terminal.
- Get the course once: open your course folder, `numpy-in-7-days`, in VS Code, and in its terminal run `git init -b starter`, `git remote add -t starter origin https://github.com/GhostyRex/numpy-crash-course.git`, `git fetch origin` and `git switch starter`.
- `bash setup.sh` creates `.venv` and installs the pinned packages. It is safe to run again.
- Every new terminal needs `source .venv/bin/activate` before `python`.
- `python speed_demo.py` compares a Python loop with NumPy on the same sum.
- `import numpy as np` is the convention every NumPy example uses.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.__version__` | The installed NumPy version, as text. | `np.__version__` |
| ★ `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| ★ `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| ★ `.max()` | The largest value. | `a.max()` |

## Examples from the lecture

**Proves NumPy imports and can add up an array** (`check_setup.py`)

```python
# import loads a library; as np gives it a short name.
import numpy as np
# np.__version__ holds the installed version as text.
print("NumPy", np.__version__)
# np.array turns a list into a NumPy array.
readings = np.array([1, 2, 3])
# sum() adds up every element of an array.
print("array sum:", readings.sum())
```

Output:

```text
NumPy 2.5.5
array sum: 6
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| A misspelled name: price instead of prices | `print(price.sum())` | `print(prices.sum())` |
| The short name np was never created | `import numpy` | `import numpy as np` |

## What you write in this lecture

- `check_setup.py`: proves NumPy imports and can add up an array
- `setup_exercise_1.py`: an array and its largest value

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
