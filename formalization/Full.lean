import Mathlib

open scoped BigOperators
open Polynomial

namespace Leipi

/-- A finite β-expansion is represented by natural digits on a finite set of
nonnegative exponents.  This matches the definition used in the Lean note. -/
def IsBetaKaprekar (β : ℝ) (N : ℕ) : Prop :=
  ∃ (m : ℕ) (_ : 1 ≤ m)
    (sA : Finset ℕ) (dA : ℕ → ℕ) (sB : Finset ℕ) (dB : ℕ → ℕ),
    (∀ i ∈ sA, (dA i : ℝ) < β) ∧
    (∀ i ∈ sB, i < m ∧ (dB i : ℝ) < β) ∧
    ((N : ℝ) ^ 2 =
      (∑ i in sA, (dA i : ℝ) * β ^ (i + m)) +
      (∑ i in sB, (dB i : ℝ) * β ^ i)) ∧
    ((∑ i in sA, (dA i : ℝ) * β ^ i) +
      (∑ i in sB, (dB i : ℝ) * β ^ i) = (N : ℝ))

/-- β = 2^(1/r). -/
noncomputable abbrev betaOf (r : ℕ) : ℝ := (2 : ℝ) ^ (1 / (r : ℝ))

lemma betaOf_gt_one (r : ℕ) (hr : 2 ≤ r) : 1 < betaOf r := by
  unfold betaOf
  apply Real.one_lt_rpow (by norm_num)
  have hrpos : (0 : ℝ) < (r : ℝ) := by exact_mod_cast (show 0 < r by omega)
  positivity

lemma betaOf_pow_mul (r q : ℕ) (hr : 0 < r) :
    betaOf r ^ (r * q) = (2 : ℝ) ^ q := by
  unfold betaOf
  rw [← Real.rpow_natCast ((2 : ℝ) ^ (1 / (r : ℝ))) (r * q)]
  rw [← Real.rpow_mul (x := (2 : ℝ)) (by norm_num) (1 / (r : ℝ)) ((r * q : ℕ) : ℝ)]
  have hrne : (r : ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hr)
  have hmul : (1 / (r : ℝ)) * ((r * q : ℕ) : ℝ) = (q : ℝ) := by
    rw [Nat.cast_mul]
    field_simp
  rw [hmul, Real.rpow_natCast]

lemma sum_two_pow_shift (n : ℕ) (hn : 1 ≤ n) :
    (∑ i in Finset.range (n - 1), (2 : ℝ) ^ (i + 1)) = (2 : ℝ) ^ n - 2 := by
  have hgeom : (∑ i in Finset.range n, (2 : ℝ) ^ i) = (2 : ℝ) ^ n - 1 := by
    rw [geom_sum_eq (by norm_num : (2 : ℝ) ≠ 1)]
    norm_num
  have hn' : n = (n - 1) + 1 := by omega
  rw [hn'] at hgeom
  rw [Finset.sum_range_succ'] at hgeom
  rw [show (n - 1) + 1 = n by omega] at hgeom
  norm_num at hgeom
  linarith

theorem betaKaprekar_family (r n : ℕ) (hr : 2 ≤ r) (hn : 2 ≤ n) :
    IsBetaKaprekar (betaOf r) (2 ^ n - 1) := by
  let m := r * n
  let sA : Finset ℕ := (Finset.range (n - 1)).image (fun i => r * (i + 1))
  let sB : Finset ℕ := {0}
  have hβ : 1 < betaOf r := betaOf_gt_one r hr
  have hposm : 0 < m := Nat.mul_pos (by omega) (by omega)
  refine ⟨m, ?_, sA, (fun _ => 1), sB, (fun _ => 1), ?_, ?_, ?_, ?_⟩
  · omega
  · intro i hi
    simpa using hβ
  · intro i hi
    simp only [sB, Finset.mem_singleton] at hi
    subst i
    exact ⟨hposm, by simpa using hβ⟩
  · have hA : (∑ i in sA, ((fun _ : ℕ => (1 : ℕ)) i : ℝ) * betaOf r ^ (i + m))
        = (2 : ℝ) ^ n * ((2 : ℝ) ^ n - 2) := by
      dsimp [sA]
      simp only [Nat.cast_one, one_mul]
      rw [Finset.sum_image (by
        intro x hx y hy hxy
        have hr0 : 0 < r := by omega
        have hxy' : x + 1 = y + 1 := Nat.mul_left_cancel hr0 hxy
        omega)]
      calc
        ∑ i in Finset.range (n - 1), betaOf r ^ (r * (i + 1) + m)
            = ∑ i in Finset.range (n - 1), betaOf r ^ (r * (n + (i + 1))) := by
              apply Finset.sum_congr rfl
              intro i hi
              congr 1
              dsimp [m]
              ring
        _ = ∑ i in Finset.range (n - 1), (2 : ℝ) ^ (n + (i + 1)) := by
              apply Finset.sum_congr rfl
              intro i hi
              exact betaOf_pow_mul r (n + (i + 1)) (by omega)
        _ = ∑ i in Finset.range (n - 1), (2 : ℝ) ^ n * (2 : ℝ) ^ (i + 1) := by
              apply Finset.sum_congr rfl
              intro i hi
              rw [pow_add]
        _ = (2 : ℝ) ^ n * ∑ i in Finset.range (n - 1), (2 : ℝ) ^ (i + 1) := by
              rw [Finset.mul_sum]
        _ = (2 : ℝ) ^ n * ((2 : ℝ) ^ n - 2) := by
              rw [sum_two_pow_shift n (by omega)]
    have hB : (∑ i in sB, ((fun _ : ℕ => (1 : ℕ)) i : ℝ) * betaOf r ^ i) = 1 := by
      simp [sB]
    rw [hA, hB]
    have hnat1 : 1 ≤ 2 ^ n := Nat.one_le_pow n 2 (by norm_num)
    rw [Nat.cast_sub hnat1]
    push_cast
    ring
  · have hA0 : (∑ i in sA, ((fun _ : ℕ => (1 : ℕ)) i : ℝ) * betaOf r ^ i)
        = (2 : ℝ) ^ n - 2 := by
      dsimp [sA]
      simp only [Nat.cast_one, one_mul]
      rw [Finset.sum_image (by
        intro x hx y hy hxy
        have hr0 : 0 < r := by omega
        have hxy' : x + 1 = y + 1 := Nat.mul_left_cancel hr0 hxy
        omega)]
      have hstep : (∑ i in Finset.range (n - 1), betaOf r ^ (r * (i + 1)))
          = ∑ i in Finset.range (n - 1), (2 : ℝ) ^ (i + 1) := by
        apply Finset.sum_congr rfl
        intro i hi
        exact betaOf_pow_mul r (i + 1) (by omega)
      rw [hstep, sum_two_pow_shift n (by omega)]
    have hB0 : (∑ i in sB, ((fun _ : ℕ => (1 : ℕ)) i : ℝ) * betaOf r ^ i) = 1 := by
      simp [sB]
    rw [hA0, hB0]
    have hnat1 : 1 ≤ 2 ^ n := Nat.one_le_pow n 2 (by norm_num)
    rw [Nat.cast_sub hnat1]
    push_cast
    ring

/-- If β is transcendental over ℚ, no N≥2 is β-Kaprekar. -/
theorem no_betaKaprekar_of_transcendental (β : ℝ) (hβ : Transcendental ℚ β) :
    ∀ N : ℕ, 2 ≤ N → ¬ IsBetaKaprekar β N := by
  intro N hN hK
  rcases hK with ⟨m, hm, sA, dA, sB, dB, hAd, hBd, hsq, hsum⟩
  let p : Polynomial ℚ :=
    (∑ i in sA, Polynomial.C ((dA i : ℕ) : ℚ) * Polynomial.X ^ (i + m)) +
    (∑ i in sB, Polynomial.C ((dB i : ℕ) : ℚ) * Polynomial.X ^ i) -
    Polynomial.C ((N : ℚ) ^ 2)
  have hp_eval : Polynomial.aeval β p = 0 := by
    simp [p, hsq, map_sum]
  have hp0 : p = 0 := (transcendental_iff.mp hβ) p hp_eval
  have hAc : ∀ i ∈ sA, dA i = 0 := by
    intro i hi
    have hc : p.coeff (i + m) = 0 := by rw [hp0]; simp
    have hcval : p.coeff (i + m) = (dA i : ℚ) := by
      have hBsum : (∑ j in sB, (if i + m = j then (dB j : ℚ) else 0)) = 0 := by
        apply Finset.sum_eq_zero
        intro j hj
        have hjlt : j < m := (hBd j hj).1
        have hne : i + m ≠ j := by omega
        simp [hne]
      have hAsum : (∑ j in sA, (if i + m = j + m then (dA j : ℚ) else 0))
          = (dA i : ℚ) := by
        rw [show (∑ j in sA, (if i + m = j + m then (dA j : ℚ) else 0))
            = (∑ j in sA, (if i = j then (dA j : ℚ) else 0)) by
          apply Finset.sum_congr rfl
          intro j hj
          by_cases h : i = j <;> simp [h, Nat.add_right_cancel_iff]]
        rw [Finset.sum_eq_single i]
        · simp
        · intro j hj hji
          simp [hji.symm]
        · intro hni
          exact (hni hi).elim
      have h0 : i + m ≠ 0 := by omega
      have hcoeffC : (Polynomial.C ((N : ℚ) ^ 2)).coeff (i + m) = 0 := by
        rw [Polynomial.coeff_C, if_neg h0]
      simp only [p, Polynomial.coeff_add, Polynomial.coeff_sub,
        Polynomial.finset_sum_coeff, Polynomial.coeff_C_mul_X_pow,
        Polynomial.coeff_C, hBsum, hAsum, hi, hcoeffC, h0, if_true, if_false]
      ring
    rw [hcval] at hc
    exact_mod_cast hc
  have hA_zero : (∑ i in sA, (dA i : ℝ) * β ^ i) = 0 := by
    apply Finset.sum_eq_zero
    intro i hi
    rw [hAc i hi]
    simp
  have hA_shift_zero : (∑ i in sA, (dA i : ℝ) * β ^ (i + m)) = 0 := by
    apply Finset.sum_eq_zero
    intro i hi
    rw [hAc i hi]
    simp
  rw [hA_shift_zero, zero_add] at hsq
  rw [hA_zero, zero_add] at hsum
  have heq : (N : ℝ) ^ 2 = (N : ℝ) := by rw [hsq, hsum]
  have hN2 : (2 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN
  nlinarith

end Leipi

-- Full formalization: check there is no `sorryAx`.
#print axioms Leipi.betaKaprekar_family
#print axioms Leipi.no_betaKaprekar_of_transcendental
