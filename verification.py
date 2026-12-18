#!/usr/bin/env python3
"""Verify the algebraic identities used in the β=2^(1/m) construction."""


def verify(m, n):
    # β^m = 2.  N = 2^n - 1.
    N = 2 ** n - 1
    assert N * N == sum(2 ** (n + i) for i in range(1, n)) + 1
    # splitting at position mn: high block A, low block B=1
    A = sum(2 ** i for i in range(1, n))
    assert A == 2 ** n - 2
    assert A + 1 == N
    # exponents are multiples of m, so these are valid β=2^(1/m) digits.
    exponents = [m * (n + i) for i in range(1, n)] + [0]
    assert all(e % m == 0 for e in exponents)
    return N, A, exponents


if __name__ == "__main__":
    for m in range(2, 6):
        for n in range(2, 6):
            N, A, exps = verify(m, n)
            print(f"m={m} n={n}: N={N}, A={A}, B=1, beta^{m}={2}")
    print("all checks passed")
