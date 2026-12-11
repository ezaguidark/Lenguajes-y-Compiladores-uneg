use std::env;
use std::time::Instant;

fn count_primes_rs(n: usize) -> usize {
    if n < 2 {
        return 0;
    }
    let mut is_prime = vec![true; n + 1];
    is_prime[0] = false;
    is_prime[1] = false;

    let limit = (n as f64).sqrt() as usize;
    for i in 2..=limit {
        if is_prime[i] {
            let mut multiple = i * i;
            while multiple <= n {
                is_prime[multiple] = false;
                multiple += i;
            }
        }
    }
    is_prime.iter().filter(|&&p| p).count()
}

fn main() {
    let args: Vec<String> = env::args().collect();
    let n: usize = args.get(1).and_then(|s| s.parse().ok()).unwrap_or(10_000_000);
    let runs: usize = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(10);
    let warmups: usize = 3;

    for _ in 0..warmups {
        std::hint::black_box(count_primes_rs(n));
    }

    let mut times_ms = Vec::with_capacity(runs);
    let mut total = 0;
    for _ in 0..runs {
        let start = Instant::now();
        total = std::hint::black_box(count_primes_rs(n));
        times_ms.push(start.elapsed().as_secs_f64() * 1000.0);
    }

    let avg_ms: f64 = times_ms.iter().sum::<f64>() / (runs as f64);
    let min_ms = times_ms.iter().cloned().fold(f64::INFINITY, f64::min);
    let max_ms = times_ms.iter().cloned().fold(f64::NEG_INFINITY, f64::max);

    println!(
        "Rust | N = {n} | Primos encontrados: {total} | Corridas: {runs} | Promedio: {avg_ms:.2f} ms | Min: {min_ms:.2f} ms | Max: {max_ms:.2f} ms"
    );
}
