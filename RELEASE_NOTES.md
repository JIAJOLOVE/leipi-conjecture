# Leipi Conjecture — v0.1.3

**A short AI-generated mathematical note, now with a complete Lean/Mathlib formalization.**

This is **not** a peer-reviewed paper and makes **no** claim of solving a famous open problem.
The result is elementary and partial: it studies a specific non-integer-base extension of
Kaprekar numbers.

## What is in this release

- Definition of a β-Kaprekar number via a finite β-expansion and a block split
- `Theorem 1`: for every integer \(m\ge2\), \(\beta=2^{1/m}\), and every \(n\ge2\),
  \(N_n=2^n-1\) is a β-Kaprekar number. Hence there are infinitely many for each such β.
- `Theorem 2`: if β is transcendental over ℚ, no \(N\ge2\) is β-Kaprekar.
- `Theorem 3` (Lean formalization): both statements are proved in
  `formalization/Full.lean`, using Lean 4.15.0 and Mathlib v4.15.0, with **no `sorry`**.
- `formalization/Leipi.lean`: a lightweight, Mathlib-free proof of the arithmetic core.
- A literature search note and an explicit statement of the result's limits.

## Verification

```text
lake env lean formalization/Full.lean
```

`#print axioms` for the two main theorems:

```text
[propext, Classical.choice, Quot.sound]
```

No `sorryAx`. The formalization uses nonnegative exponent finite β-expansions;
the remark about negative-exponent expansions in the prose note is not separately formalized.

## Authorship and honest scope

- Problem, direction, and release decision: **JIAJOLOVE**
- Proof drafts, literature notes, Lean formalization, and explanatory text: **DeepSeek AI**
- Not peer-reviewed; no journal submission.
- The “top math journal” title is a GitHub joke.
- A related Chinese paper by Guan Xungui (2025) proves the integer-base infinite result;
  this note addresses a different, non-integer-base question.

## Files

- [`paper.md`](paper.md) — the note
- [`formalization/Full.lean`](formalization/Full.lean) — full Lean/Mathlib formalization
- [`formalization/Leipi.lean`](formalization/Leipi.lean) — Mathlib-free arithmetic core
- [`literature-search.md`](literature-search.md) — search scope and related works
- [`ABOUT_THIS_NOTE.md`](ABOUT_THIS_NOTE.md) — AI-generation statement and caveats
