# NumPy commands used in NumPy in 7 Days

Every NumPy function, method and attribute the course uses, with the lecture that first uses it.

| Command | What it does | Example | First used in |
|---|---|---|---|
| `@` | Matrix multiplication; the dot product for two vectors. | `weights @ day` | [Module 03, Lecture 05: Linear algebra: the @ operator, dot, norm and solve](module-03-lecture-05-linear-algebra.md) |
| `np.__version__` | The installed NumPy version, as text. | `np.__version__` | [Module 00, Lecture 02: Environment and setup](module-00-lecture-02-environment-and-setup.md) |
| `np.abs` | The absolute value of every element. | `np.abs(a)` | [Module 03, Lecture 02: Universal functions](module-03-lecture-02-universal-functions.md) |
| `.all()` | True if every value is true. | `(a > 0).all()` | [Module 04, Lecture 01: Aggregates and missing values](module-04-lecture-01-aggregates.md) |
| `np.allclose` | True if all elements are close. | `np.allclose(a, b)` | [Module 03, Lecture 01: Arithmetic on whole arrays](module-03-lecture-01-arithmetic.md) |
| `.any()` | True if at least one value is true. | `(a > 28).any()` | [Module 04, Lecture 01: Aggregates and missing values](module-04-lecture-01-aggregates.md) |
| `np.arange` | Evenly spaced numbers from start up to, not including, stop. | `np.arange(0, 10, 2)` | [Module 01, Lecture 01: What NumPy is and why it exists](module-01-lecture-01-what-is-numpy.md) |
| `np.argmax` | The flat position of the largest value. | `np.argmax(cube)` | [Module 04, Lecture 03: Spread and position](module-04-lecture-03-spread-and-position.md) |
| `.argmax()` | The flat position of the largest value. | `a.argmax()` | [Module 04, Lecture 03: Spread and position](module-04-lecture-03-spread-and-position.md) |
| `.argmin()` | The flat position of the smallest value. | `a.argmin()` | [Module 04, Lecture 03: Spread and position](module-04-lecture-03-spread-and-position.md) |
| `np.argpartition` | Positions that put the k-th value in place, for a fast top k. | `np.argpartition(a, -3)[-3:]` | [Module 04, Lecture 03: Spread and position](module-04-lecture-03-spread-and-position.md) |
| `np.argsort` | The positions that would sort the array. | `np.argsort(a)` | [Module 04, Lecture 03: Spread and position](module-04-lecture-03-spread-and-position.md) |
| `np.argwhere` | The coordinates of every true value, one row each. | `np.argwhere(a > 28)` | [Module 02, Lecture 04: Fancy indexing and finding positions](module-02-lecture-04-fancy-indexing-and-where.md) |
| `np.array` | Make an array from a list (or nested lists). | `np.array([[1, 2], [3, 4]])` | [Module 00, Lecture 02: Environment and setup](module-00-lecture-02-environment-and-setup.md) |
| `np.array_equal` | True if two arrays have the same shape and values. | `np.array_equal(a, b)` | [Module 01, Lecture 03: Data types: dtype, astype and nbytes](module-01-lecture-03-data-types.md) |
| `np.array_split` | Split into pieces that may be unequal. | `np.array_split(a, 3)` | [Module 05, Lecture 04: Splitting arrays](module-05-lecture-04-splitting.md) |
| `.astype()` | A converted copy with another dtype. | `a.astype(np.float32)` | [Module 01, Lecture 03: Data types: dtype, astype and nbytes](module-01-lecture-03-data-types.md) |
| `np.bincount` | Count whole numbers by value; minlength fixes the length. | `np.bincount(hours, minlength=24)` | [Module 04, Lecture 05: Counting and grouping](module-04-lecture-05-counting-and-grouping.md) |
| `np.broadcast_shapes` | The shape two shapes broadcast to, or an error. | `np.broadcast_shapes((3, 1), (4,))` | [Module 03, Lecture 03: The broadcasting rules](module-03-lecture-03-broadcasting-rules.md) |
| `rng.choice()` | Pick values at random from an array or from 0 to n-1. | `rng.choice(504, size=12, replace=False)` | [Module 06, Lecture 01: Capstone: the greenhouse week from a file](module-06-lecture-01-load-the-week.md) |
| `np.clip` | Limit every element to a range. | `np.clip(a, 0, 100)` | [Module 03, Lecture 02: Universal functions](module-03-lecture-02-universal-functions.md) |
| `np.concatenate` | Join arrays along an existing axis. | `np.concatenate([a, b])` | [Module 05, Lecture 03: Joining arrays](module-05-lecture-03-joining.md) |
| `.copy()` | An independent copy, safe to change. | `b = a.copy()` | [Module 02, Lecture 02: Slicing and views](module-02-lecture-02-slicing-and-views.md) |
| `np.cumsum` | Running totals. | `np.cumsum(a)` | [Module 04, Lecture 04: Cumulative, change, standardizing and trends](module-04-lecture-04-cumulative-and-standardizing.md) |
| `np.datetime64` | A date and time, with a chosen precision. | `np.datetime64("2026-06-01T00")` | [Module 05, Lecture 05: Dates and times](module-05-lecture-05-dates-and-times.md) |
| `np.diff` | Differences between neighbours; one value fewer. | `np.diff(a)` | [Module 04, Lecture 04: Cumulative, change, standardizing and trends](module-04-lecture-04-cumulative-and-standardizing.md) |
| `np.digitize` | The band each value falls in, given the edges. | `np.digitize(a, [20, 25, 28])` | [Module 04, Lecture 05: Counting and grouping](module-04-lecture-05-counting-and-grouping.md) |
| `np.dot` | The dot product of two vectors. | `np.dot(a, w)` | [Module 03, Lecture 05: Linear algebra: the @ operator, dot, norm and solve](module-03-lecture-05-linear-algebra.md) |
| `.dtype` | The element type. | `a.dtype` | [Module 01, Lecture 03: Data types: dtype, astype and nbytes](module-01-lecture-03-data-types.md) |
| `np.errstate` | Change how NumPy reports floating-point problems inside a with block. | `with np.errstate(divide="ignore"):` | [Module 03, Lecture 02: Universal functions](module-03-lecture-02-universal-functions.md) |
| `np.expand_dims` | Add an axis of length 1. | `np.expand_dims(v, 1)` | [Module 05, Lecture 01: Reshape, flatten, squeeze and rearranging](module-05-lecture-01-reshape.md) |
| `np.eye` | The identity matrix: ones on the diagonal. | `np.eye(3)` | [Module 01, Lecture 04: Creating arrays: zeros, full, arange, linspace and eye](module-01-lecture-04-creating-arrays.md) |
| `.flags` | Memory-layout facts, e.g. whether rows are stored side by side. | `m.flags["C_CONTIGUOUS"]` | [Module 05, Lecture 02: Transpose and moving axes](module-05-lecture-02-transpose-and-axes.md) |
| `.flatten()` | A flat copy, always independent. | `m.flatten()` | [Module 05, Lecture 01: Reshape, flatten, squeeze and rearranging](module-05-lecture-01-reshape.md) |
| `np.flip` | Reverse the order of elements. | `np.flip(a)` | [Module 05, Lecture 01: Reshape, flatten, squeeze and rearranging](module-05-lecture-01-reshape.md) |
| `np.float32` | 32-bit decimals: half the memory of float64, fewer digits. | `a.astype(np.float32)` | [Module 01, Lecture 03: Data types: dtype, astype and nbytes](module-01-lecture-03-data-types.md) |
| `np.float64` | 64-bit decimals: NumPy's default float. | `np.zeros(3, dtype=np.float64)` | [Module 01, Lecture 03: Data types: dtype, astype and nbytes](module-01-lecture-03-data-types.md) |
| `np.full` | An array of one repeated value. | `np.full((2, 3), 7.5)` | [Module 01, Lecture 04: Creating arrays: zeros, full, arange, linspace and eye](module-01-lecture-04-creating-arrays.md) |
| `np.genfromtxt` | Read a text file; empty fields become nan. | `np.genfromtxt(path, delimiter=",")` | [Module 06, Lecture 01: Capstone: the greenhouse week from a file](module-06-lecture-01-load-the-week.md) |
| `np.histogram` | Count values between bin edges. | `np.histogram(a, bins=[0, 20, 25, 35])` | [Module 04, Lecture 05: Counting and grouping](module-04-lecture-05-counting-and-grouping.md) |
| `np.hsplit` | Split into columns. | `np.hsplit(m, 3)` | [Module 05, Lecture 04: Splitting arrays](module-05-lecture-04-splitting.md) |
| `np.iinfo` | The smallest and largest value an integer type holds. | `np.iinfo(np.uint8).max` | [Module 01, Lecture 03: Data types: dtype, astype and nbytes](module-01-lecture-03-data-types.md) |
| `rng.integers()` | Random whole numbers from low up to, not including, high. | `rng.integers(0, 10, size=5)` | [Module 01, Lecture 05: Random arrays and reproducibility](module-01-lecture-05-random-arrays.md) |
| `np.isclose` | Element-wise equality with a tolerance, for decimals. | `np.isclose(0.1 + 0.2, 0.3)` | [Module 03, Lecture 02: Universal functions](module-03-lecture-02-universal-functions.md) |
| `np.isin` | True where a value is in a given list. | `np.isin(hours, [6, 12, 18])` | [Module 02, Lecture 05: Search and membership](module-02-lecture-05-search-and-membership.md) |
| `np.isnan` | True where a value is missing (nan). | `np.isnan(a)` | [Module 03, Lecture 02: Universal functions](module-03-lecture-02-universal-functions.md) |
| `np.linalg.norm` | The length of a vector. | `np.linalg.norm(v)` | [Module 03, Lecture 05: Linear algebra: the @ operator, dot, norm and solve](module-03-lecture-05-linear-algebra.md) |
| `np.linalg.solve` | Solve A @ x == b for x. | `np.linalg.solve(A, b)` | [Module 03, Lecture 05: Linear algebra: the @ operator, dot, norm and solve](module-03-lecture-05-linear-algebra.md) |
| `np.linspace` | Exactly num values from start to stop, stop included. | `np.linspace(0, 1, 5)` | [Module 01, Lecture 03: Data types: dtype, astype and nbytes](module-01-lecture-03-data-types.md) |
| `np.load` | Read an array from a .npy file. | `np.load(path)` | [Module 06, Lecture 01: Capstone: the greenhouse week from a file](module-06-lecture-01-load-the-week.md) |
| `np.loadtxt` | Read a clean text file into an array. | `np.loadtxt(path, delimiter=",")` | [Module 06, Lecture 01: Capstone: the greenhouse week from a file](module-06-lecture-01-load-the-week.md) |
| `.max()` | The largest value. | `a.max()` | [Module 00, Lecture 02: Environment and setup](module-00-lecture-02-environment-and-setup.md) |
| `np.maximum` | The larger of two values, element by element. | `np.maximum(a, 0)` | [Module 03, Lecture 02: Universal functions](module-03-lecture-02-universal-functions.md) |
| `.mean()` | The average, over everything or along an axis. | `cube.mean(axis=(1, 2))` | [Module 04, Lecture 01: Aggregates and missing values](module-04-lecture-01-aggregates.md) |
| `np.median` | The middle value. | `np.median(a)` | [Module 04, Lecture 03: Spread and position](module-04-lecture-03-spread-and-position.md) |
| `np.meshgrid` | Coordinate grids from two vectors. | `np.meshgrid(x, y, indexing="ij")` | [Module 03, Lecture 03: The broadcasting rules](module-03-lecture-03-broadcasting-rules.md) |
| `.min()` | The smallest value. | `a.min()` | [Module 04, Lecture 01: Aggregates and missing values](module-04-lecture-01-aggregates.md) |
| `np.moveaxis` | Move one axis to a new position. | `np.moveaxis(cube, -1, 0)` | [Module 05, Lecture 02: Transpose and moving axes](module-05-lecture-02-transpose-and-axes.md) |
| `np.nan` | Not a number: NumPy's marker for a missing decimal value. | `np.array([1.0, np.nan])` | [Module 04, Lecture 01: Aggregates and missing values](module-04-lecture-01-aggregates.md) |
| `np.nanmean` | The mean, skipping missing values. | `np.nanmean(week, axis=(1, 2))` | [Module 04, Lecture 01: Aggregates and missing values](module-04-lecture-01-aggregates.md) |
| `np.nansum` | The sum, skipping missing values. | `np.nansum(a)` | [Module 04, Lecture 01: Aggregates and missing values](module-04-lecture-01-aggregates.md) |
| `.nbytes` | Memory used by the elements, in bytes. | `a.nbytes` | [Module 01, Lecture 03: Data types: dtype, astype and nbytes](module-01-lecture-03-data-types.md) |
| `.ndim` | The number of axes. | `a.ndim` | [Module 01, Lecture 02: The ndarray: shape, ndim and size](module-01-lecture-02-the-ndarray.md) |
| `np.newaxis` | Adds a length-1 axis, e.g. to turn a vector into a column. | `v[:, np.newaxis]` | [Module 03, Lecture 03: The broadcasting rules](module-03-lecture-03-broadcasting-rules.md) |
| `rng.normal()` | Random values from a bell curve with a mean and a spread. | `rng.normal(22.0, 3.0, size=(3, 7, 24))` | [Module 01, Lecture 05: Random arrays and reproducibility](module-01-lecture-05-random-arrays.md) |
| `np.ones` | An array of ones with the given shape. | `np.ones((2, 3))` | [Module 01, Lecture 04: Creating arrays: zeros, full, arange, linspace and eye](module-01-lecture-04-creating-arrays.md) |
| `np.pad` | Add a border around an array. | `np.pad(a, 1)` | [Module 05, Lecture 01: Reshape, flatten, squeeze and rearranging](module-05-lecture-01-reshape.md) |
| `np.percentile` | The value a given percent of the data falls below. | `np.percentile(a, [25, 50, 75])` | [Module 04, Lecture 03: Spread and position](module-04-lecture-03-spread-and-position.md) |
| `rng.permutation()` | A shuffled copy of an array, or of 0 to n-1. | `rng.permutation(10)` | [Module 05, Lecture 04: Splitting arrays](module-05-lecture-04-splitting.md) |
| `np.pi` | The constant pi. | `np.sin(np.pi / 2)` | [Module 06, Lecture 03: Capstone stage 2: calibrate and remove the sun](module-06-lecture-03-correction.md) |
| `np.polyfit` | Fit a polynomial; degree 1 gives the slope and the start of a line. | `np.polyfit(x, y, 1)` | [Module 04, Lecture 04: Cumulative, change, standardizing and trends](module-04-lecture-04-cumulative-and-standardizing.md) |
| `np.prod` | Multiply the values together. | `np.prod((3, 7, 24))` | [Module 05, Lecture 02: Transpose and moving axes](module-05-lecture-02-transpose-and-axes.md) |
| `np.ptp` | The range: largest minus smallest. | `np.ptp(a)` | [Module 04, Lecture 01: Aggregates and missing values](module-04-lecture-01-aggregates.md) |
| `np.random.default_rng` | A random generator; the same seed gives the same numbers. | `rng = np.random.default_rng(2024)` | [Module 01, Lecture 05: Random arrays and reproducibility](module-01-lecture-05-random-arrays.md) |
| `np.random.Generator` | The type of a random generator, for checks and tests. | `isinstance(rng, np.random.Generator)` | [Module 01, Lecture 05: Random arrays and reproducibility](module-01-lecture-05-random-arrays.md) |
| `.ravel()` | A flat version, a view when possible. | `m.ravel()` | [Module 05, Lecture 01: Reshape, flatten, squeeze and rearranging](module-05-lecture-01-reshape.md) |
| `np.repeat` | Repeat each element. | `np.repeat(a, 2)` | [Module 05, Lecture 01: Reshape, flatten, squeeze and rearranging](module-05-lecture-01-reshape.md) |
| `.reshape()` | The same values in a new shape, in reading order; one size may be -1. | `hourly.reshape(-1, 24)` | [Module 02, Lecture 01: Indexing](module-02-lecture-01-indexing.md) |
| `np.roll` | Shift elements along an axis; the end wraps to the start. | `np.roll(a, 1)` | [Module 05, Lecture 01: Reshape, flatten, squeeze and rearranging](module-05-lecture-01-reshape.md) |
| `np.round` | Round every element; halves go to the nearest even number. | `np.round(a, 2)` | [Module 03, Lecture 02: Universal functions](module-03-lecture-02-universal-functions.md) |
| `np.save` | Write an array to a .npy file, exactly. | `np.save(path, a)` | [Module 06, Lecture 01: Capstone: the greenhouse week from a file](module-06-lecture-01-load-the-week.md) |
| `np.savetxt` | Write a 1D or 2D array to a text file such as a CSV file. | `np.savetxt(path, t, delimiter=",", fmt="%.2f")` | [Module 06, Lecture 01: Capstone: the greenhouse week from a file](module-06-lecture-01-load-the-week.md) |
| `np.searchsorted` | Where values would go in a sorted array, to keep it sorted. | `np.searchsorted(edges, x, side="right")` | [Module 02, Lecture 05: Search and membership](module-02-lecture-05-search-and-membership.md) |
| `.shape` | The size of each axis, as a tuple. | `a.shape` | [Module 01, Lecture 02: The ndarray: shape, ndim and size](module-01-lecture-02-the-ndarray.md) |
| `np.shares_memory` | True if two arrays use the same memory (a view). | `np.shares_memory(a, b)` | [Module 02, Lecture 02: Slicing and views](module-02-lecture-02-slicing-and-views.md) |
| `np.sin` | The sine of every element, in radians. | `np.sin(np.pi * x / 12)` | [Module 06, Lecture 03: Capstone stage 2: calibrate and remove the sun](module-06-lecture-03-correction.md) |
| `.size` | The total number of elements. | `a.size` | [Module 01, Lecture 02: The ndarray: shape, ndim and size](module-01-lecture-02-the-ndarray.md) |
| `np.sort` | A sorted copy, smallest first. | `np.sort(a)[::-1]` | [Module 04, Lecture 03: Spread and position](module-04-lecture-03-spread-and-position.md) |
| `np.split` | Split into equal pieces, or at given positions. | `np.split(a, [2, 5])` | [Module 05, Lecture 04: Splitting arrays](module-05-lecture-04-splitting.md) |
| `np.sqrt` | The square root of every element. | `np.sqrt(a)` | [Module 03, Lecture 02: Universal functions](module-03-lecture-02-universal-functions.md) |
| `np.squeeze` | Remove axes of length 1. | `np.squeeze(a)` | [Module 05, Lecture 01: Reshape, flatten, squeeze and rearranging](module-05-lecture-01-reshape.md) |
| `np.stack` | Join arrays along a new axis. | `np.stack([a, b], axis=1)` | [Module 05, Lecture 03: Joining arrays](module-05-lecture-03-joining.md) |
| `.std()` | The standard deviation; ddof=1 for a sample. | `a.std(ddof=1)` | [Module 04, Lecture 03: Spread and position](module-04-lecture-03-spread-and-position.md) |
| `.sum()` | Add the values, over everything or along an axis. | `m.sum(axis=0)` | [Module 00, Lecture 02: Environment and setup](module-00-lecture-02-environment-and-setup.md) |
| `.T` | The transpose: reverses the order of the axes. | `m.T` | [Module 05, Lecture 02: Transpose and moving axes](module-05-lecture-02-transpose-and-axes.md) |
| `np.testing.assert_allclose` | A test check that two arrays are close, with a clear failure message. | `np.testing.assert_allclose(a, b)` | [Module 03, Lecture 02: Universal functions](module-03-lecture-02-universal-functions.md) |
| `np.tile` | Repeat the whole array. | `np.tile(a, 2)` | [Module 05, Lecture 01: Reshape, flatten, squeeze and rearranging](module-05-lecture-01-reshape.md) |
| `np.timedelta64` | A length of time. | `np.timedelta64(30, "h")` | [Module 05, Lecture 05: Dates and times](module-05-lecture-05-dates-and-times.md) |
| `.tolist()` | Plain Python lists with plain Python numbers. | `a.tolist()` | [Module 04, Lecture 02: The axis idea](module-04-lecture-02-the-axis-idea.md) |
| `.transpose()` | Reorder the axes. | `cube.transpose(1, 0, 2)` | [Module 05, Lecture 02: Transpose and moving axes](module-05-lecture-02-transpose-and-axes.md) |
| `np.uint16` | Unsigned 16-bit whole numbers: 0 to 65535. | `a.astype(np.uint16)` | [Module 01, Lecture 03: Data types: dtype, astype and nbytes](module-01-lecture-03-data-types.md) |
| `np.uint8` | Unsigned 8-bit whole numbers: 0 to 255. | `a.astype(np.uint8)` | [Module 01, Lecture 03: Data types: dtype, astype and nbytes](module-01-lecture-03-data-types.md) |
| `np.unique` | Distinct values, optionally with their counts. | `np.unique(a, return_counts=True)` | [Module 04, Lecture 05: Counting and grouping](module-04-lecture-05-counting-and-grouping.md) |
| `np.unravel_index` | Turn a flat position into coordinates. | `np.unravel_index(i, cube.shape)` | [Module 04, Lecture 03: Spread and position](module-04-lecture-03-spread-and-position.md) |
| `np.vstack` | Stack rows; a flat array becomes one new row. | `np.vstack([table, row])` | [Module 07, Lecture 02: Capstone stage 5: pack the week for export](module-07-lecture-02-export.md) |
| `np.where` | With one argument: the positions of true values. With three: choose x or y. | `np.where(a > 2, a, 0)` | [Module 02, Lecture 04: Fancy indexing and finding positions](module-02-lecture-04-fancy-indexing-and-where.md) |
| `np.zeros` | An array of zeros with the given shape. | `np.zeros((2, 3))` | [Module 01, Lecture 02: The ndarray: shape, ndim and size](module-01-lecture-02-the-ndarray.md) |

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
