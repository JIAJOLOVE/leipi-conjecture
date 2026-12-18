import Init.Omega

/-!
# Leipi / Kaprekar construction formalization (Lean 4 core)

This file formalizes the arithmetic core of Theorem 1 of the preprint:
for `p = 2^n` (n ≥ 1),

    (p - 1)^2 = (p - 2) * p + 1.

Interpretation: put β = 2^(1/m). Then β^(m*n) = 2^n = p and the identity
is exactly the split
    N^2 = A * β^(m*n) + B,
with N = 2^n - 1, A = 2^n - 2, B = 1, A + B = N.
The digit exponents and the binary expansion are described in the paper;
this file proves the arithmetic identity and the geometric digit-sum lemma,
not the Real-number semantics.
The transcendental-base part is not formalized here (it needs analysis).

No Mathlib is required. `omega` and basic Nat lemmas are in Lean's core.
-/

namespace Leipi

/-- Sum of the binary powers used in the high block: ∑_{i=0}^{n-1} 2^i. -/
def sumPow2 : Nat → Nat
  | 0 => 0
  | n + 1 => sumPow2 n + 2 ^ n

/-- ∑_{i=0}^{n-1} 2^i = 2^n - 1. -/
theorem sumPow2_eq (n : Nat) : sumPow2 n = 2 ^ n - 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
      unfold sumPow2
      rw [ih, Nat.pow_succ]
      have hpos : 1 ≤ 2 ^ n := by
        have := Nat.pow_pos (by decide : 0 < 2) (n := n)
        omega
      omega

/-- The high-block digit sum ∑_{i=1}^{n-1} 2^i equals 2^n - 2. -/
theorem high_digit_sum (n : Nat) (_hn : 1 ≤ n) :
    sumPow2 n - 1 = 2 ^ n - 2 := by
  rw [sumPow2_eq]
  have hpos : 1 ≤ 2 ^ n := by
    have := Nat.pow_pos (by decide : 0 < 2) (n := n)
    omega
  omega

/-- For p ≥ 2: (p−1)² = (p−2)p + 1. -/
theorem square_decomp (p : Nat) (hp : 2 ≤ p) :
    (p - 1) ^ 2 = (p - 2) * p + 1 := by
  have h1 : (p - 1) * (p - 1) = (p - 1) * p - (p - 1) := by
    simpa using Nat.mul_sub_left_distrib (p - 1) p 1
  have h2 : (p - 1) * p = p * p - p := by
    calc
      (p - 1) * p = p * (p - 1) := Nat.mul_comm (p - 1) p
      _ = p * p - p * 1 := by rw [Nat.mul_sub_left_distrib]
      _ = p * p - p := by rw [Nat.mul_one]
  have h3 : p * (p - 2) = p * p - p * 2 := by
    rw [Nat.mul_sub_left_distrib]
  have h4 : (p - 2) * p = p * (p - 2) := Nat.mul_comm (p - 2) p
  have hpp : 2 * p ≤ p * p := by
    calc
      2 * p = p * 2 := Nat.mul_comm 2 p
      _ ≤ p * p := Nat.mul_le_mul_left p hp
  rw [Nat.pow_two, h1, h2, h4, h3]
  omega

/-- 2^n ≥ 2 for n ≥ 1. -/
theorem two_pow_ge_two (n : Nat) (hn : 1 ≤ n) : 2 ≤ 2 ^ n := by
  cases n with
  | zero => omega
  | succ k =>
      rw [Nat.pow_succ]
      have hpos : 0 < 2 ^ k := Nat.pow_pos (by decide : 0 < 2)
      have h1 : 1 ≤ 2 ^ k := by omega
      calc
        2 = 2 * 1 := by omega
        _ ≤ 2 * 2 ^ k := Nat.mul_le_mul_left 2 h1
        _ = 2 ^ k * 2 := Nat.mul_comm 2 (2 ^ k)

/-- Arithmetic identity behind the β = 2^(1/m) Kaprekar construction. -/
theorem kaprekar_identity (n : Nat) (hn : 1 ≤ n) :
    (2 ^ n - 1) ^ 2 = (2 ^ n - 2) * 2 ^ n + 1 := by
  have hp : 2 ≤ 2 ^ n := two_pow_ge_two n hn
  simpa using square_decomp (2 ^ n) hp

/-- The split-sum part of the theorem in Nat arithmetic. -/
theorem kaprekar_split (m n : Nat) (_hm : 2 ≤ m) (hn : 2 ≤ n) :
    let N := 2 ^ n - 1
    let A := 2 ^ n - 2
    let B := 1
    A + B = N ∧ N ^ 2 = A * (2 ^ n) + B := by
  have hge : 2 ≤ 2 ^ n := two_pow_ge_two n (by omega)
  have hsum : (2 ^ n - 2) + 1 = 2 ^ n - 1 := by omega
  have hsquare : (2 ^ n - 1) ^ 2 = (2 ^ n - 2) * 2 ^ n + 1 :=
    kaprekar_identity n (by omega)
  exact ⟨hsum, hsquare⟩

end Leipi

-- Confirm the main theorem does not depend on `sorryAx`.
#print axioms Leipi.kaprekar_identity
#print axioms Leipi.kaprekar_split
#print axioms Leipi.high_digit_sum
