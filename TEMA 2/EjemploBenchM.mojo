from collections import List
from math import sqrt
from sys import argv
from time import perf_counter_ns


fn count_primes_mojo(n: Int) -> Int:
    if n < 2:
        return 0
    var is_prime = List[Bool](capacity=n + 1)
    for _ in range(n + 1):
        is_prime.append(True)
    is_prime[0] = False
    is_prime[1] = False

    let limit = Int(sqrt(Float64(n)))
    for i in range(2, limit + 1):
        if is_prime[i]:
            var multiple = i * i
            while multiple <= n:
                is_prime[multiple] = False
                multiple += i

    var count = 0
    for idx in range(n + 1):
        if is_prime[idx]:
            count += 1
    return count


fn main() raises:
    let args = argv()
    var n = 10_000_000
    var runs = 10
    if len(args) >= 2:
        n = Int(args[1])
    if len(args) >= 3:
        runs = Int(args[2])

    let warmups = 3
    for _ in range(warmups):
        _ = count_primes_mojo(n)

    var sum_ms: Float64 = 0.0
    var min_ms: Float64 = 1e18
    var max_ms: Float64 = 0.0
    var total = 0

    for _ in range(runs):
        let t0 = perf_counter_ns()
        total = count_primes_mojo(n)
        let elapsed_ms = Float64(perf_counter_ns() - t0) / 1_000_000.0
        sum_ms += elapsed_ms
        if elapsed_ms < min_ms:
            min_ms = elapsed_ms
        if elapsed_ms > max_ms:
            max_ms = elapsed_ms

    let avg_ms = sum_ms / Float64(runs)
    print(
        "Mojo | N =", n,
        "| Primos encontrados:", total,
        "| Corridas:", runs,
        "| Promedio:", avg_ms, "ms",
        "| Min:", min_ms, "ms",
        "| Max:", max_ms, "ms"
    )
