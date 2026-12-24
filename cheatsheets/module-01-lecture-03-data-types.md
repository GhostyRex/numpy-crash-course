# Module 01, Lecture 03: Data types: dtype, astype and nbytes

*NumPy in 7 Days · Day 1 · NumPy 2.5.5 · A helper for this lecture: watch it first, then keep this open while you practise.*

The dtype decides the bytes per element and which values fit.

## Key ideas

- `a.dtype` sets the bytes per element; `a.nbytes` is the size times the bytes per element.
- `a.astype(np.float32)` returns a converted copy: keep it, or nothing changes.
- Shrinking a type can silently wrap (300 as `uint8` is 44) or lose digits.
- `np.iinfo(np.uint8)` shows an integer type's smallest and largest values.

## NumPy commands in this lecture

★ = new in this lecture. The others come from earlier lectures.

| Command | What it does | Example |
|---|---|---|
| ★ `.dtype` | The element type. | `a.dtype` |
| ★ `.nbytes` | Memory used by the elements, in bytes. | `a.nbytes` |
| ★ `np.float32` | 32-bit decimals: half the memory of float64, fewer digits. | `a.astype(np.float32)` |
| ★ `np.linspace` | Exactly num values from start to stop, stop included. | `np.linspace(0, 1, 5)` |
| ★ `.astype()` | A converted copy with another dtype. | `a.astype(np.float32)` |
| ★ `np.uint8` | Unsigned 8-bit whole numbers: 0 to 255. | `a.astype(np.uint8)` |
| ★ `np.iinfo` | The smallest and largest value an integer type holds. | `np.iinfo(np.uint8).max` |
| ★ `np.uint16` | Unsigned 16-bit whole numbers: 0 to 65535. | `a.astype(np.uint16)` |
| ★ `np.float64` | 64-bit decimals: NumPy's default float. | `np.zeros(3, dtype=np.float64)` |
| ★ `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` |

## Examples from the lecture

**The default dtypes for whole numbers and decimals** (`example_m01_l03_01.py`)

```python
import numpy as np
# dtype is the type that every element shares.
print(np.array([1, 2, 3]).dtype)
print(np.array([1.5, 2.5]).dtype)
```

Output:

```text
int64
float64
```

**Nbytes: memory used by float64 and float32** (`example_m01_l03_02.py`)

```python
import numpy as np
# nbytes is the memory the elements use, in bytes.
print(np.zeros(1000).nbytes)
# dtype= picks the type when you make an array.
small = np.zeros(1000, dtype=np.float32)
print(small.nbytes)
```

Output:

```text
8000
4000
```

**Astype returns a converted copy** (`example_m01_l03_03.py`)

```python
import numpy as np
# np.linspace(0, 1, 1000) spaces 1000 points evenly.
a = np.linspace(0, 1, 1000)
# astype() returns a converted copy of the array.
b = a.astype(np.float32)
print(str(a.dtype), str(b.dtype))
```

Output:

```text
float64 float32
```

**Overflow: values wrap around silently** (`example_m01_l03_04.py`)

```python
import numpy as np
# uint8 holds whole numbers from 0 to 255 only.
small = np.array([300, -1, 256]).astype(np.uint8)
print(small)
```

Output:

```text
[ 44 255   0]
```

**Type limits with iinfo, and float32 precision** (`example_m01_l03_05.py`)

```python
import numpy as np
# np.iinfo() gives the limits of a whole-number type.
info = np.iinfo(np.uint8)
print(info.min, info.max)
# float32 keeps only about seven digits.
print(float(np.float32(16_777_217)))
```

Output:

```text
0 255
16777216.0
```

## Bug fixes

| The mistake | Wrong | Right |
|---|---|---|
| Astype's result was thrown away | `readings.astype(np.float32)` | `readings = readings.astype(np.float32)` |
| Uint8 is too small for 310 | `print(visitors.astype(np.uint8))` | `print(visitors.astype(np.uint16))` |
| Float32 keeps only about seven digits | `cents = np.float32(16_777_217)` | `cents = np.float64(16_777_217)` |

## What you write in this lecture

- `practice_m01_l03.py`: convert, measure and check limits (`to_float32`, `memory_bytes`, `to_uint8`, `uint8_range`)
- `test_m01_l03.py`: tests for the practice file (4 tests)

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
