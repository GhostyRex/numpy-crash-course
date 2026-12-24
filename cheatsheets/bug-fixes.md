# Bug fixes in NumPy in 7 Days

Every bug the lectures plant on purpose, with the wrong line and the fix, in course order.


## [Module 00, Lecture 02: Environment and setup](module-00-lecture-02-environment-and-setup.md)

| The mistake | Wrong | Right |
|---|---|---|
| A misspelled name: price instead of prices | `print(price.sum())` | `print(prices.sum())` |
| The short name np was never created | `import numpy` | `import numpy as np` |

## [Module 00, Lecture 03: Your first test](module-00-lecture-03-your-first-test.md)

| The mistake | Wrong | Right |
|---|---|---|
| The formula forgot to add 32 | `return celsius * 9 / 5` | `return celsius * 9 / 5 + 32` |
| A single equals sign inside assert | `assert to_fahrenheit(20) = 68` | `assert to_fahrenheit(20) == 68` |

## [Module 01, Lecture 01: What NumPy is and why it exists](module-01-lecture-01-what-is-numpy.md)

| The mistake | Wrong | Right |
|---|---|---|
| A list repeated instead of doubled | `prices = [2, 3, 5]` | `prices = np.array([2, 3, 5])` |
| A power on a plain list | `sides = [1.5, 2.0, 2.5]` | `sides = np.array([1.5, 2.0, 2.5])` |

## [Module 01, Lecture 02: The ndarray: shape, ndim and size](module-01-lecture-02-the-ndarray.md)

| The mistake | Wrong | Right |
|---|---|---|
| Len counts only the rows | `print(len(planner))` | `print(planner.size)` |
| Rows of different lengths | `shelves = np.array([[1, 2], [3]])` | `shelves = np.array([[1, 2], [3, 4]])` |
| One string turns the whole array into text | `temps = np.array([20, 21, "22"])` | `temps = np.array([20, 21, 22])` |

## [Module 01, Lecture 03: Data types: dtype, astype and nbytes](module-01-lecture-03-data-types.md)

| The mistake | Wrong | Right |
|---|---|---|
| Astype's result was thrown away | `readings.astype(np.float32)` | `readings = readings.astype(np.float32)` |
| Uint8 is too small for 310 | `print(visitors.astype(np.uint8))` | `print(visitors.astype(np.uint16))` |
| Float32 keeps only about seven digits | `cents = np.float32(16_777_217)` | `cents = np.float64(16_777_217)` |

## [Module 01, Lecture 04: Creating arrays: zeros, full, arange, linspace and eye](module-01-lecture-04-creating-arrays.md)

| The mistake | Wrong | Right |
|---|---|---|
| The shape must be one tuple | `plan = np.zeros(3, 3)` | `plan = np.zeros((3, 3))` |
| Arange leaves out its stop | `evens = np.arange(0, 20, 2)` | `evens = np.arange(0, 21, 2)` |
| The third argument is the count of points | `checkpoints = np.linspace(0, 1, 4)` | `checkpoints = np.linspace(0, 1, 5)` |
| A decimal step can include the stop | `prices = np.arange(1, 1.3, 0.1)` | `prices = np.linspace(1, 1.2, 3)` |

## [Module 01, Lecture 05: Random arrays and reproducibility](module-01-lecture-05-random-arrays.md)

| The mistake | Wrong | Right |
|---|---|---|
| A new generator for every roll repeats the first number | `rolls = [np.random.default_rng(42).integers(1, 7)` | `rolls = [rng.integers(1, 7)` |
| Without a seed every run is different | `a = np.random.default_rng().random(3)`<br>`b = np.random.default_rng().random(3)` | `a = np.random.default_rng(7).random(3)`<br>`b = np.random.default_rng(7).random(3)` |

## [Module 02, Lecture 01: Indexing](module-02-lecture-01-indexing.md)

| The mistake | Wrong | Right |
|---|---|---|
| Counting from one instead of zero | `print(jars[3])` | `print(jars[2])` |
| Index 5 is past the end of five elements | `print(hours[5])` | `print(hours[-1])` |
| Row and column swapped | `print(lockers[1, 2])` | `print(lockers[2, 1])` |
| Two indices on a 3D array return a row, not a value | `print(cube[1, 2])` | `print(cube[1, 2, 3])` |

## [Module 02, Lecture 02: Slicing and views](module-02-lecture-02-slicing-and-views.md)

| The mistake | Wrong | Right |
|---|---|---|
| The stop is left out | `print(temps[1:3])` | `print(temps[1:4])` |
| A slice changed the original | `clean = raw[:2]` | `clean = raw[:2].copy()` |
| A slice keeps the axis | `print(table[:, 0:1].shape)` | `print(table[:, 0].shape)` |
| A step of 1 walks forwards | `print(count[::1])` | `print(count[::-1])` |

## [Module 02, Lecture 03: Boolean masks](module-02-lecture-03-boolean-masks.md)

| The mistake | Wrong | Right |
|---|---|---|
| Python's and cannot combine whole arrays | `print(x[(x > 2) and (x < 8)])` | `print(x[(x > 2) & (x < 8)])` |
| & binds tighter than > | `print(x[x > 2 & x < 8])` | `print(x[(x > 2) & (x < 8)])` |
| > leaves out the boundary | `print((customers > 20).sum())` | `print((customers >= 20).sum())` |
| A second name is not a copy | `capped = prices` | `capped = prices.copy()` |

## [Module 02, Lecture 04: Fancy indexing and finding positions](module-02-lecture-04-fancy-indexing-and-where.md)

| The mistake | Wrong | Right |
|---|---|---|
| Two lists pick pairs, not a block | `print(seats[[0, 1], [2, 3]].shape)` | `print(seats[0:2, 2:4].shape)` |
| Where returns a tuple of index arrays | `print(len(np.where(x > 4)))` | `print(len(np.where(x > 4)[0]))` |
| An empty result has no first element | `print(found[0])` | `print(found[0] if len(found) else -1)` |

## [Module 02, Lecture 05: Search and membership](module-02-lecture-05-search-and-membership.md)

| The mistake | Wrong | Right |
|---|---|---|
| Isin's first argument decides the shape | `print(np.isin(watched, hours))` | `print(np.isin(hours, watched))` |
| A value on an edge goes below it by default | `print(np.searchsorted(edges, 25.0))` | `print(np.searchsorted(edges, 25.0, side="right"))` |
| Searchsorted needs sorted edges | `edges = np.array([25.0, 15.0, 20.0])` | `edges = np.array([15.0, 20.0, 25.0])` |

## [Module 03, Lecture 01: Arithmetic on whole arrays](module-03-lecture-01-arithmetic.md)

| The mistake | Wrong | Right |
|---|---|---|
| Floor division drops the decimals | `print(sales.sum() // 2)` | `print(sales.sum() / 2)` |
| += cannot turn whole numbers into decimals | `prices += 0.5` | `prices = prices + 0.5` |
| Division happens before subtraction | `print(new - old / old * 100)` | `print((new - old) / old * 100)` |
| True division keeps the fraction | `print(minutes / 60)` | `print(minutes // 60)` |

## [Module 03, Lecture 02: Universal functions](module-03-lecture-02-universal-functions.md)

| The mistake | Wrong | Right |
|---|---|---|
| Math.sqrt on an array | `print(math.sqrt(areas))` | `print(np.sqrt(areas))` |
| == on decimals | `print(total == 0.3)` | `print(np.isclose(total, 0.3))` |
| Max finds one biggest value; maximum compares element by element | `print(np.max(readings, 0))` | `print(np.maximum(readings, 0))` |
| Round goes to whole numbers | `print(np.round(sizes))` | `print(np.round(sizes * 2) / 2)` |

## [Module 03, Lecture 03: The broadcasting rules](module-03-lecture-03-broadcasting-rules.md)

| The mistake | Wrong | Right |
|---|---|---|
| Three values against four columns | `print((scores + bonus)[2])` | `print((scores + bonus[:, np.newaxis])[2])` |
| Two flat arrays of different lengths | `table = rows * cols` | `table = rows[:, np.newaxis] * cols` |
| The column decides the rows | `print((suppliers[:, np.newaxis] - shops).shape)` | `print((shops[:, np.newaxis] - suppliers).shape)` |

## [Module 03, Lecture 04: Broadcasting in practice](module-03-lecture-04-broadcasting-in-practice.md)

| The mistake | Wrong | Right |
|---|---|---|
| Factors went along the columns | `print((ones * factors)[1])` | `print((ones * factors[:, np.newaxis])[1])` |
| Three offsets against 24 hours | `fixed = cube + offsets` | `fixed = cube + offsets[:, np.newaxis, np.newaxis]` |

## [Module 03, Lecture 05: Linear algebra: the @ operator, dot, norm and solve](module-03-lecture-05-linear-algebra.md)

| The mistake | Wrong | Right |
|---|---|---|
| * multiplies but does not add up | `print(prices * quantities)` | `print(prices @ quantities)` |
| Two weights for three sensors | `weights = np.array([0.5, 0.5])` | `weights = np.array([0.5, 0.3, 0.2])` |
| Solve takes the matrix first | `print(np.linalg.solve(b, A))` | `print(np.linalg.solve(A, b))` |

## [Module 04, Lecture 01: Aggregates and missing values](module-04-lecture-01-aggregates.md)

| The mistake | Wrong | Right |
|---|---|---|
| Sum counts; mean gives the fraction | `print((sun_hours > 5).sum())` | `print((sun_hours > 5).mean())` |
| One nan makes the mean nan | `print(readings.mean())` | `print(np.nanmean(readings))` |
| All asks whether every value matches | `print((temps > 28).all())` | `print((temps > 28).any())` |

## [Module 04, Lecture 02: The axis idea](module-04-lecture-02-the-axis-idea.md)

| The mistake | Wrong | Right |
|---|---|---|
| Axis 0 gives one total per column | `print(meals.sum(axis=0))` | `print(meals.sum(axis=1))` |
| The totals lost their axis | `shares = m / m.sum(axis=1)` | `shares = m / m.sum(axis=1, keepdims=True)` |
| Axis 0 collapsed the sensors | `print(cube.max(axis=0))` | `print(cube.max(axis=(1, 2)))` |

## [Module 04, Lecture 03: Spread and position](module-04-lecture-03-spread-and-position.md)

| The mistake | Wrong | Right |
|---|---|---|
| Std divides by n by default | `print(round(heights.std(), 2))` | `print(round(heights.std(ddof=1), 2))` |
| Argmax gives a flat position | `print(grid.argmax())` | `print(*np.unravel_index(grid.argmax(), shape))` |
| Sort is smallest first | `print(np.sort(scores)[:2])` | `print(np.sort(scores)[::-1][:2])` |

## [Module 04, Lecture 04: Cumulative, change, standardizing and trends](module-04-lecture-04-cumulative-and-standardizing.md)

| The mistake | Wrong | Right |
|---|---|---|
| On a square grid the means went along the columns | `print((m - m.mean(axis=1))[0])` | `print((m - m.mean(axis=1, keepdims=True))[0])` |
| A drop is negative, so max misses it | `print(np.diff(temps).max())` | `print(np.abs(np.diff(temps)).max())` |

## [Module 04, Lecture 05: Counting and grouping](module-04-lecture-05-counting-and-grouping.md)

| The mistake | Wrong | Right |
|---|---|---|
| Unique without return_counts | `print(np.unique(fruit))` | `print(np.unique(fruit, return_counts=True)[1])` |
| Bincount stops at the largest value | `print(len(np.bincount(hours)))` | `print(len(np.bincount(hours, minlength=24)))` |
| Three edges make only two bands | `edges = [0, 12, 40]` | `edges = [0, 12, 40, 100]` |

## [Module 05, Lecture 01: Reshape, flatten, squeeze and rearranging](module-05-lecture-01-reshape.md)

| The mistake | Wrong | Right |
|---|---|---|
| Only one dimension may be -1 | `print(hourly.reshape(-1, -1).shape)` | `print(hourly.reshape(-1, 24).shape)` |
| Ravel gave a view | `flat = grid.ravel()` | `flat = grid.flatten()` |
| Roll by -1 brings the NEXT hour | `print(temps - np.roll(temps, -1))` | `print(temps - np.roll(temps, 1))` |

## [Module 05, Lecture 02: Transpose and moving axes](module-05-lecture-02-transpose-and-axes.md)

| The mistake | Wrong | Right |
|---|---|---|
| Reshape re-cut the data | `print(sales.reshape(3, 2)[0])` | `print(sales.T[0])` |
| T reverses every axis | `print(cube.T.shape)` | `print(cube.transpose(1, 0, 2).shape)` |
| Source and destination swapped | `print(np.moveaxis(cube, 0, -1).shape)` | `print(np.moveaxis(cube, -1, 0).shape)` |

## [Module 05, Lecture 03: Joining arrays](module-05-lecture-03-joining.md)

| The mistake | Wrong | Right |
|---|---|---|
| Concatenate takes a list of arrays | `print(np.concatenate(week1, week2))` | `print(np.concatenate([week1, week2]))` |
| Concatenate joins end to end | `print(np.concatenate([s0, s1]).shape)` | `print(np.stack([s0, s1]).shape)` |
| The totals have one dimension too few | `totals = np.array([3.0, 3.0])` | `totals = np.array([3.0, 3.0])[:, np.newaxis]` |

## [Module 05, Lecture 04: Splitting arrays](module-05-lecture-04-splitting.md)

| The mistake | Wrong | Right |
|---|---|---|
| Split needs equal pieces | `plates = np.split(cookies, 3)` | `plates = np.array_split(cookies, 3)` |
| Split pieces keep their axis | `print(first.shape)` | `print(first[:, 0].shape)` |
| The cut position is where the second piece starts | `weekdays, weekend = np.split(week, [4])` | `weekdays, weekend = np.split(week, [5])` |

## [Module 05, Lecture 05: Dates and times](module-05-lecture-05-dates-and-times.md)

| The mistake | Wrong | Right |
|---|---|---|
| A difference is a duration, not a number | `print(arrived - left)` | `print((arrived - left) / np.timedelta64(1, "h"))` |
| The shape was reversed | `week = hours.reshape(24, 7)` | `week = hours.reshape(7, 24)` |

## [Module 06, Lecture 01: Capstone: the greenhouse week from a file](module-06-lecture-01-load-the-week.md)

| The mistake | Wrong | Right |
|---|---|---|
| A CSV file loads as a flat table | `print(back.shape)` | `print(back.reshape(2, 2, 3).shape)` |
| Loadtxt refuses empty fields | `table = np.loadtxt(path, delimiter=",")` | `table = np.genfromtxt(path, delimiter=",")` |

## [Module 06, Lecture 02: Capstone stage 1: find and fill the dropouts](module-06-lecture-02-dropouts.md)

| The mistake | Wrong | Right |
|---|---|---|
| Mean of a row with a gap is nan | `means = rooms.mean(axis=1, keepdims=True)` | `means = np.nanmean(rooms, axis=1, keepdims=True)` |
| One mean for the whole table | `means = np.nanmean(rooms)` | `means = np.nanmean(rooms, axis=1, keepdims=True)` |

## [Module 06, Lecture 03: Capstone stage 2: calibrate and remove the sun](module-06-lecture-03-correction.md)

| The mistake | Wrong | Right |
|---|---|---|
| The offsets lined up with the hours | `fixed = cube + offsets` | `fixed = cube + offsets[:, np.newaxis, np.newaxis]` |
| With three hours, the wrong broadcast raises no error | `fixed = cube + offsets` | `fixed = cube + offsets[:, np.newaxis, np.newaxis]` |

## [Module 06, Lecture 04: Capstone stage 3: count and locate the alerts](module-06-lecture-04-alerts.md)

| The mistake | Wrong | Right |
|---|---|---|
| Greater-or-equal counts the limit itself | `print((temps >= 28.0).sum())` | `print((temps > 28.0).sum())` |
| Where gives rows and columns separately | `print(np.where(grid > 28)[0])` | `print(np.argwhere(grid > 28)[0])` |

## [Module 06, Lecture 05: Capstone: the intake and alert pipeline](module-06-lecture-05-intake-and-alerts.md)

| The mistake | Wrong | Right |
|---|---|---|
| Two names for one array | `filled = week` | `filled = week.copy()` |

## [Module 07, Lecture 01: Capstone stage 4: sensor statistics](module-07-lecture-01-sensor-statistics.md)

| The mistake | Wrong | Right |
|---|---|---|
| Axis 0 collapsed the sensors | `print(cube.std(axis=0).shape)` | `print(cube.std(axis=(1, 2)).shape)` |
| The means lined up with the hours | `means = cube.mean(axis=(1, 2))` | `means = cube.mean(axis=(1, 2), keepdims=True)` |

## [Module 07, Lecture 02: Capstone stage 5: pack the week for export](module-07-lecture-02-export.md)

| The mistake | Wrong | Right |
|---|---|---|
| Transposing first changed the row order | `table = cube.transpose(1, 0, 2).reshape(-1, 4)` | `table = cube.reshape(-1, 4)` |
| A mean per row has the wrong length | `means = table.mean(axis=1)` | `means = table.mean(axis=0)` |

## [Module 07, Lecture 03: Capstone: the analysis and report](module-07-lecture-03-analysis-and-report.md)

| The mistake | Wrong | Right |
|---|---|---|
| A method without brackets is never called | `print(not np.isnan(clean).any)` | `print(not np.isnan(clean).any())` |

## [Module 07, Lecture 04: The app: service and views](module-07-lecture-04-app-service-and-views.md)

| The mistake | Wrong | Right |
|---|---|---|
| A format code for one number used on an array | `print(f"Means: {means:.1f}")` | `print(f"Means: {np.round(means, 1)}")` |

## [Module 07, Lecture 05: The app: the interactive command line](module-07-lecture-05-command-line-app.md)

| The mistake | Wrong | Right |
|---|---|---|
| The last valid index is one less than the length | `print("ok" if choice <= len(hours) else "refused")` | `print("ok" if choice < len(hours) else "refused")` |

## Practise more

- More bug fixes: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
- More practice: [GrowTechSkill Skill Gym](https://growtechskill.com/skill-gym/)
