"""Speed check: Python list vs NumPy array. Run from the repository root:  python speed_demo.py
(Supplied with the course - read it, run it, do not change it.)"""
import time

import numpy as np

N = 1_000_000


def best_time(fn, repeats=5):
    """Run fn several times and keep the fastest time (removes random noise)."""
    best = float("inf")
    for _ in range(repeats):
        start = time.perf_counter()
        fn()
        best = min(best, time.perf_counter() - start)
    return best


py_list = list(range(N))
np_array = np.arange(N)

list_time = best_time(lambda: [x * x for x in py_list])  # one element at a time, in Python
numpy_time = best_time(lambda: np_array * np_array)      # whole array at once, in C

print(f"NumPy version : {np.__version__}")
print(f"Squaring {N:,} numbers")
print(f"  Python list : {list_time:.4f} seconds")
print(f"  NumPy array : {numpy_time:.4f} seconds")
print(f"  NumPy is about {list_time / numpy_time:.0f}x faster on this machine")
