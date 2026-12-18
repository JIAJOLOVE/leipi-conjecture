# Lean 4 formalization

File: [`Leipi.lean`](Leipi.lean)  
Version: Lean 4.15.0 core, no Mathlib, no `sorry`.

Compile:

```text
lean formalization\Leipi.lean
```

Proven in Lean:

- `Leipi.sumPow2_eq` — \(\sum_{i=0}^{n-1}2^i = 2^n-1\)
- `Leipi.high_digit_sum` — \(\sum_{i=1}^{n-1}2^i = 2^n-2\)
- `Leipi.square_decomp` — \((p-1)^2=(p-2)p+1\) for \(p\ge2\)
- `Leipi.kaprekar_identity` — \((2^n-1)^2=(2^n-2)2^n+1\)
- `Leipi.kaprekar_split` — \(A+B=N\) and \(N^2=A\cdot2^n+B\)

`#print axioms` output:

```text
'Leipi.kaprekar_identity' depends on axioms: [propext, Quot.sound]
'Leipi.kaprekar_split' depends on axioms: [propext, Quot.sound]
'Leipi.high_digit_sum' depends on axioms: [propext, Quot.sound]
```

No `sorryAx`.

## Scope

This formalizes the **arithmetic core** of Theorem 1. It does not formalize:

- existence of the real root \(\beta=2^{1/m}\) and a `Real`/`β`-expansion API;
- the full digit-sequence semantics in a proof assistant;
- the transcendental obstruction (Theorem 2), which needs a real/algebraic
  number library such as Mathlib.

The Lean code is an honest partial formalization, not a claim that the whole
paper is formally verified.
