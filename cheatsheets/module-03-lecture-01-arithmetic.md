# Module 03, Lecture 01: Arithmetic on whole arrays

*NumPy in 7 Days · Day 3 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

Operators work element by element, and a single number is stretched to every element.

## Key ideas

- `a + b`, `a * b` and `a ** 2` work pairwise on equal shapes.
- `/` always gives floats; `//` and `%` keep whole numbers.
- `a += 0.5` on an integer array fails: `+=` can't change the dtype.
- Write formulas once for a whole array, e.g. Celsius to Fahrenheit.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `np.allclose` | True if all elements are close. | `np.allclose(a, b)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `.dtype` | The element type. | `a.dtype` |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |

## Examples from the lecture

**Every operator works element by element** (`example_m03_l01_01.py`)

```python
import numpy as np
a = np.array([10, 20, 30])
b = np.array([1, 2, 3])
# Each operator pairs the elements up by position.
print(a + b)
print(a - b)
print(a * b)
print(a / b)
# ** is a power, // divides and rounds down, % is the rest.
print(a ** 2)
print(a // 7, a % 7)
```

Output:

```text
[11 22 33]
[ 9 18 27]
[10 40 90]
[10. 10. 10.]
[100 400 900]
[1 2 4] [3 6 2]
```

**A single number is applied to every element** (`example_m03_l01_02.py`)

```python
import numpy as np
a = np.array([10, 20, 30])
# A single number is applied to every element.
print(a * 2)
print(a + 0.5)
print(100 / a)
```

Output:

```text
[20 40 60]
[10.5 20.5 30.5]
[10.          5.          3.33333333]
```

**Shapes that do not fit raise an error** (`example_m03_l01_03.py`)

```python
import numpy as np
long = np.array([1, 2, 3])
short = np.array([1, 2])
print(long + short)
```

Output (the last line of the error):

```text
ValueError: operands could not be broadcast together with shapes (3,) (2,)
```

**Result types, and floor division with negatives** (`example_m03_l01_04.py`)

```python
import numpy as np
a = np.array([10, 20, 30])
print(str((a / 2).dtype), str((a // 2).dtype))
# // rounds down, toward minus infinity.
print(np.array([-7]) // 2)
print(np.array([-7]) % 3)
```

Output:

```text
float64 int64
[-4]
[2]
```

**An in-place operator cannot change the dtype** (`example_m03_l01_05.py`)

```python
import numpy as np
x = np.array([1, 2, 3])
x += 0.5
print(x)
```

Output (the last line of the error):

```text
numpy._core._exceptions._UFuncOutputCastingError: Cannot cast ufunc 'add' output from dtype('float64') to dtype('int64') with casting rule 'same_kind'
```

**Two formulas on whole arrays** (`example_m03_l01_06.py`)

```python
import numpy as np
c = np.array([0, 100, -40])
print(c * 9 / 5 + 32)
old = np.array([50.0, 80.0])
new = np.array([60.0, 60.0])
print((new - old) / old * 100)
```

Output:

```text
[ 32. 212. -40.]
[ 20. -25.]
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Floor division drops the decimals | `print(sales.sum() // 2)` | `print(sales.sum() / 2)` |
| += cannot turn whole numbers into decimals | `prices += 0.5` | `prices = prices + 0.5` |
| Division happens before subtraction | `print(new - old / old * 100)` | `print((new - old) / old * 100)` |
| True division keeps the fraction | `print(minutes / 60)` | `print(minutes // 60)` |

## What you write in this lecture

- `practice_m03_l01.py`: four formulas on whole arrays (`percent_change`, `celsius_to_fahrenheit`, `average_pair`, `whole_and_remainder`)
- `test_m03_l01.py`: tests for the practice file, with allclose (4 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
