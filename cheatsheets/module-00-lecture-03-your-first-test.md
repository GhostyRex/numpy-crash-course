# Module 00, Lecture 03: Your first test

*NumPy in 7 Days · Day 0 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

A test is a function whose name starts with `test_` and that uses `assert`; `pytest -q` runs every test it finds.

## Key ideas

- Test files and test functions both start with `test_`.
- `assert condition` fails the test when the condition is false.
- `python -m pytest -q path/to/test_file.py` runs one file.
- A failure shows the file, the line and the values it compared: read it before changing code.

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| The formula forgot to add 32 | `return celsius * 9 / 5` | `return celsius * 9 / 5 + 32` |
| A single equals sign inside assert | `assert to_fahrenheit(20) = 68` | `assert to_fahrenheit(20) == 68` |

## What you write in this lecture

- `temperature.py`: the function we test: Celsius to Fahrenheit (`celsius_to_fahrenheit`)
- `test_temperature.py`: three tests for the conversion (3 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
