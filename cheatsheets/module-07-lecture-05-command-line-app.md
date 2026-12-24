# Module 07, Lecture 05: The app: the interactive command line

*NumPy in 7 Days · Day 7 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

A menu loop that reads choices, checks them and calls the views.

## Key ideas

- `while True:` shows the menu, reads a choice and acts on it.
- Check input before using it: a whole number, and below the size of that axis.
- End of input (Ctrl+D) raises `EOFError` at any prompt: the menu treats it as exit, and `ask_number` returns `None`.
- Tests replace the keyboard with a fake `input_fn` that hands out prepared answers.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` |

## Examples from the lecture

**A menu loop** (`example_m07_l05_01.py`)

```python
answers = ["1", "9", "4"]
for choice in answers:
    if choice == "4":
        print("Goodbye.")
        # break stops the loop at once.
        break
    known = choice in {"1", "2", "3"}
    print("Option" if known else "Unknown")
```

Output:

```text
Option
Unknown
Goodbye.
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| The last valid index is one less than the length | `print("ok" if choice <= len(hours) else "refused")` | `print("ok" if choice < len(hours) else "refused")` |

## What you write in this lecture

- `app/control_center.py`: the interactive menu (`ask_number`, `inspect`, `run_cli`)
- `app/test_control_center.py`: tests for the menu with a fake keyboard (`fake_session`, `input_fn`, `test_weekly_report_then_exit`, `test_inspect_a_reading`, `test_bad_input_is_refused`, `test_end_of_input_mid_question`)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
