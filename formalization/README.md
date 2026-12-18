# Lean 4 formalization

Lean 4.15.0 + Mathlib v4.15.0.

## Files

- [`Full.lean`](Full.lean) — **full Mathlib formalization**
  - general `IsBetaKaprekar` definition with finite digit sets and split sums
  - `Leipi.betaKaprekar_family`: for every `2 ≤ r`, `2 ≤ n`,
    `N = 2^n - 1` is a β-Kaprekar number for `β = 2^(1/r)`
  - `Leipi.no_betaKaprekar_of_transcendental`: if `Transcendental ℚ β`,
    then no `N ≥ 2` is β-Kaprekar
  - compiled with no `sorry`
- [`Leipi.lean`](Leipi.lean) — Mathlib-free arithmetic-core formalization
  (`square_decomp`, `kaprekar_identity`, `kaprekar_split`, digit-sum lemmas)

## Compile

With Mathlib v4.15.0 dependencies installed (we used a local Mathlib checkout
and `lake exe cache get`):

```text
lake env lean formalization/Full.lean
```

`#print axioms` output for the two main theorems:

```text
'Leipi.betaKaprekar_family' depends on axioms: [propext, Classical.choice, Quot.sound]
'Leipi.no_betaKaprekar_of_transcendental' depends on axioms: [propext, Classical.choice, Quot.sound]
```

No `sorryAx`.

## Scope

`Full.lean` formalizes both main theorems from the preprint with the
nonnegative-exponent finite β-expansion definition. The paper's remark about
negative exponents is not separately formalized (one can clear them by a power
of β); all quantitative claims in the formal definition are covered.

`Leipi.lean` remains as a lightweight pure-core proof requiring no Mathlib.
