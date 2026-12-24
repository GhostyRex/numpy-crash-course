# Module 03, Lecture 05: Linear algebra: the @ operator, dot, norm and solve

*NumPy in 7 Days · Day 3 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

`@` multiplies matrices; `np.linalg` measures vectors and solves equations.

## Key ideas

- `a * w` multiplies element by element; `a @ w` is the dot product.
- `m @ v` applies a matrix to a vector; the inner sizes must match.
- `np.linalg.norm(v)` is a vector's length; `np.linalg.solve(A, b)` finds `x` with `A @ x == b`.
- A weighted average of sensors is `weights @ day` for one day's (sensors, hours) table.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `@` | Matrix multiplication; the dot product for two vectors. | `weights @ day` |
| ★ `np.dot` | The dot product of two vectors. | `np.dot(a, w)` |
| ★ `np.linalg.norm` | The length of a vector. | `np.linalg.norm(v)` |
| ★ `np.linalg.solve` | Solve A @ x == b for x. | `np.linalg.solve(A, b)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.random.default_rng` | A random generator; the same seed gives the same numbers. | `rng = np.random.default_rng(2024)` |
| `rng.normal()` | Random values from a bell curve with a mean and a spread. | `rng.normal(22.0, 3.0, size=(3, 7, 24))` |
| `np.testing.assert_allclose` | A test check that two arrays are close, with a clear failure message. | `np.testing.assert_allclose(a, b)` |

## Examples from the lecture

*** versus @ versus np.dot** (`example_m03_l05_01.py`)

```python
import numpy as np
prices = np.array([2.0, 3.0, 5.0])
quantities = np.array([1, 2, 3])
print(prices * quantities)
# @ multiplies the pairs and adds them up: a dot product.
print(prices @ quantities)
# np.dot() does the same as @.
print(np.dot(prices, quantities))
```

Output:

```text
[ 2.  6. 15.]
23.0
23.0
```

**A weighted average over sensors with @** (`example_m03_l05_02.py`)

```python
import numpy as np
day = np.array([[20.0, 21.0, 22.0, 23.0],
                [22.0, 23.0, 24.0, 25.0],
                [24.0, 25.0, 26.0, 27.0]])
weights = np.array([0.5, 0.3, 0.2])
# weights @ day weights each sensor's row, hour by hour.
print(weights @ day)
```

Output:

```text
[21.4 22.4 23.4 24.4]
```

**Np.linalg.norm and np.linalg.solve** (`example_m03_l05_03.py`)

```python
import numpy as np
# np.linalg.norm() gives a vector's length.
print(np.linalg.norm(np.array([3.0, 4.0])))
A = np.array([[2.0, 1.0], [1.0, -1.0]])
b = np.array([5.0, 1.0])
# np.linalg.solve(A, b) finds the x where A @ x equals b.
print(np.linalg.solve(A, b))
```

Output:

```text
5.0
[2. 1.]
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| * multiplies but does not add up | `print(prices * quantities)` | `print(prices @ quantities)` |
| Two weights for three sensors | `weights = np.array([0.5, 0.5])` | `weights = np.array([0.5, 0.3, 0.2])` |
| Solve takes the matrix first | `print(np.linalg.solve(b, A))` | `print(np.linalg.solve(A, b))` |

## What you write in this lecture

- `practice_m03_l05.py`: weighted average, length and solve (`weighted_day_average`, `vector_length`, `solve_two_equations`)
- `test_m03_l05.py`: tests for the practice file: a loop as the answer key, and multiplying back (3 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
