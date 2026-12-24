# Module 00, Lecture 01: Course overview

*NumPy in 7 Days · Day 0 · Your quick reference for this lecture. It helps you; it doesn't replace the lecture.*

NumPy in 7 Days teaches NumPy by building a greenhouse temperature monitor: a cube of readings (3 sensors, 7 days,
24 hours), cleaned, analysed, reported and served by an interactive app that you write yourself.

## What you start with

- `setup.sh`, `requirements.txt` and `speed_demo.py`, plus these cheatsheets.
- Everything else (every example, practice file, test, the capstone and the app) you type yourself.

## How every lecture works

1. Type the code three lines at a time, each step explained.
2. Predict the output, then run it.
3. Fix the planted bugs, then do the exercises.
4. Write the practice file and its tests, and run them with pytest.

## The route

| Day | Module | You build |
|---|---|---|
| 0 | 00 Overview | Setup, the speed check, your first test |
| 1 | 01 Setup and arrays | Arrays, shapes, dtypes, creating and random arrays |
| 2 | 02 Indexing and slicing | Indexing, views, masks, fancy indexing, search |
| 3 | 03 Operations and broadcasting | Arithmetic, ufuncs, broadcasting, linear algebra |
| 4 | 04 Math and statistics | Aggregates, axes, spread, standardizing, counting |
| 5 | 05 Reshaping, joining, splitting | Reshape, transpose, concatenate, split, dates |
| 6 | 06 Capstone pipeline | Load the week, fill gaps, correct, find alerts |
| 7 | 07 Report and app | Statistics, export, the report, the menu app |

## Commands you'll use

```bash
bash setup.sh                    # once, from the course root
source .venv/bin/activate        # in every new terminal
python speed_demo.py             # the NumPy speed check
python -m pytest -q              # run every test you have written
```

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
