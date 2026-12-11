#!/usr/bin/env python3
import math
import statistics
import sys
import time


def count_primes_py(n: int) -> int:
    if n < 2:
        return 0
    is_prime = bytearray(b"\x01") * (n + 1)
    is_prime[0] = 0
    is_prime[1] = 0
    limit = math.isqrt(n)
    for i in range(2, limit + 1):
        if is_prime[i]:
            start = i * i
            step_count = ((n - start) // i) + 1
            is_prime[start : n + 1 : i] = b"\x00" * step_count
    return sum(is_prime)


def main() -> None:
    n = int(sys.argv[1]) if len(sys.argv) >= 2 else 10_000_000
    runs = int(sys.argv[2]) if len(sys.argv) >= 3 else 10
    warmups = 3

    for _ in range(warmups):
        count_primes_py(n)

    times_ms = []
    total = 0
    for _ in range(runs):
        t0 = time.perf_counter()
        total = count_primes_py(n)
        times_ms.append((time.perf_counter() - t0) * 1000.0)

    avg_ms = statistics.mean(times_ms)
    print(
        f"Python | N = {n} | Primos encontrados: {total} | Corridas: {runs} | "
        f"Promedio: {avg_ms:.2f} ms | Min: {min(times_ms):.2f} ms | Max: {max(times_ms):.2f} ms"
    )


if __name__ == "__main__":
    main()
