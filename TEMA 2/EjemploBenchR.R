#!/usr/bin/env Rscript

count_primes_r <- function(n) {
  if (n < 2L) return(0L)
  is_prime <- rep(TRUE, n + 1L)
  is_prime[1L] <- FALSE
  limit <- as.integer(floor(sqrt(n)))
  if (limit >= 2L) {
    for (i in 2L:limit) {
      if (is_prime[i]) {
        multiples <- seq.int(from = i * i, to = n, by = i)
        is_prime[multiples] <- FALSE
      }
    }
  }
  sum(is_prime)
}

main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  n <- if (length(args) >= 1L) as.integer(args[1]) else 10000000L
  runs <- if (length(args) >= 2L) as.integer(args[2]) else 10L
  warmups <- 3L

  for (w in seq_len(warmups)) {
    invisible(count_primes_r(n))
  }

  times_ms <- numeric(runs)
  total <- 0L
  for (r in seq_len(runs)) {
    t0 <- proc.time()[["elapsed"]]
    total <- count_primes_r(n)
    times_ms[r] <- (proc.time()[["elapsed"]] - t0) * 1000.0
  }

  cat(sprintf("R | N = %d | Primos encontrados: %d | Corridas: %d | Promedio: %.2f ms | Min: %.2f ms | Max: %.2f ms\n",
              n, total, runs, mean(times_ms), min(times_ms), max(times_ms)))
}

main()
