import OMAStatements.S_oeis_a005434
/-!
Prefix comparisons for the free-extension recurrence.
No assumptions on the period-set conjecture are imported here.
-/
namespace Rowland.Renewal
open Finset

def pref (v : ℕ → ℤ) (n : ℕ) := ∑ i ∈ range n, v i

theorem step (v : ℕ → ℤ) (n : ℕ) : pref v (n+1) = pref v n + v n := by
  exact sum_range_succ _ _

/-- A finite certificate propagates under the homogeneous recurrence. -/
theorem propagate {v : ℕ → ℤ} {k : ℕ}
    (init : 0 < pref v k)
    (slab : ∀ i, k ≤ i → i ≤ 2*k → 0 < v i)
    (recurrence : ∀ i, 2*k < i → v i = pref v ((i+1)/2)) :
    ∀ n, k ≤ n → 0 < v n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hnk
    by_cases small : n ≤ 2*k
    · exact slab n hnk small
    rw [recurrence n (by omega)]
    have pos : ∀ i, k ≤ i → i ≤ n → 0 < pref v i := by
      intro i
      induction i with
      | zero =>
        intro h _
        have eq : k = 0 := by omega
        rwa [eq] at init
      | succ i hi =>
        intro h b
        by_cases e : k = i+1
        · rwa [e] at init
        rw [step]
        exact add_pos (hi (by omega) (by omega)) (ih i (by omega) (by omega))
    exact pos _ (by omega) (by omega)

/-- Pairing consecutive source terms allows one of the two to be negative. -/
theorem paired {v : ℕ → ℤ} {k : ℕ}
    (base : 0 ≤ pref v k) (next : 0 ≤ pref v (k+1))
    (pairs : ∀ i, k ≤ i → 0 ≤ v i + v (i+1)) :
    ∀ n, k ≤ n → 0 ≤ pref v n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hnk
    by_cases e : n = k
    · rwa [e]
    by_cases f : n = k + 1
    · rwa [f]
    obtain ⟨i, rfl⟩ : ∃ i, n = i+1+1 := ⟨n-2, by omega⟩
    rw [step, step, add_assoc]
    exact add_nonneg (ih i (by omega) (by omega)) (pairs i (by omega))

def src (v : ℕ → ℤ) (t : ℕ) : ℤ := v t - pref v ((t+1)/2)

/-- If source prefixes are nonnegative then so are the resulting prefixes. -/
theorem prefix_comparison {v : ℕ → ℤ} (h : ∀ n, 0 ≤ pref (src v) n) :
    ∀ n, 0 ≤ pref v n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    have eq : pref (src v) n = pref v n - ∑ i ∈ range n, pref v ((i+1)/2) := by
      simp only [pref, src, sum_sub_distrib]
    have s : 0 ≤ ∑ i ∈ range n, pref v ((i+1)/2) := by
      apply sum_nonneg
      intro i hi
      have lt := mem_range.mp hi
      exact ih _ (by omega)
    have t := h n
    rw [eq] at t
    omega
end Rowland.Renewal
#print axioms Rowland.Renewal.propagate
#print axioms Rowland.Renewal.paired
#print axioms Rowland.Renewal.prefix_comparison

namespace Rowland.Renewal

/-- Two consecutive source terms suffice because both shorter prefixes
    have already entered the positive range. -/
theorem pair_propagate {v : ℕ → ℤ}
    (initial : ∀ i, 161 ≤ i → i ≤ 711 → 0 < pref v i)
    (pairs : ∀ i, 710 ≤ i → 0 ≤ src v i + src v (i+1)) :
    ∀ n, 161 ≤ n → 0 < pref v n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hnk
    by_cases small : n ≤ 711
    · exact initial n hnk small
    obtain ⟨i,rfl⟩ : ∃ i, n = i+1+1 := ⟨n-2, by omega⟩
    have p := pairs i (by omega)
    unfold src at p
    have h₀ := ih i (by omega) (by omega)
    have h₁ := ih ((i+1)/2) (by omega) (by omega)
    have h₂ := ih ((i+1+1)/2) (by omega) (by omega)
    rw [step, step]
    omega

/-- Center the odd and even estimates separately. -/
def oddSeq (R B : ℕ → ℤ) (i : ℕ) := R i - 3*B i
def evenSeq (A R B : ℕ → ℤ) (i : ℕ) := A i - R i - 4*B i

def rowDiff (A : ℕ → ℤ) (n : ℕ) := A (n+13) - A (n+12) - A (n+1) + A n

/-- An exact conditional reduction, independent of the asymptotic draft.
    The initial comparisons and the two unbounded hypotheses are explicit. -/
theorem criterion (A R B : ℕ → ℤ)
    (small : ∀ n, 1 ≤ n → n ≤ 1287 → 0 < rowDiff A n)
    (initial : ∀ i, 161 ≤ i → i ≤ 711 →
      0 < pref (oddSeq R B) i ∧ 0 < pref (evenSeq A R B) i)
    (pairs : ∀ i, 710 ≤ i →
      0 ≤ src (oddSeq R B) i + src (oddSeq R B) (i+1) ∧
      0 ≤ src (evenSeq A R B) i + src (evenSeq A R B) (i+1))
    (residual : ∀ n, 1288 ≤ n →
      3 * pref (if n % 2 = 1 then oddSeq R B else evenSeq A R B)
          ((n/4+1)/2) ≤ rowDiff A n) :
    ∀ n : ℕ, 1 ≤ n → A (n+1) - A n < A (n+13) - A (n+12) := by
  intro n hn
  suffices h : 0 < rowDiff A n by unfold rowDiff at h; omega
  by_cases sm : n ≤ 1287
  · exact small n hn sm
  apply lt_of_lt_of_le _ (residual n (by omega))
  apply mul_pos (by decide : (0 : ℤ) < 3)
  split
  · exact pair_propagate (fun i a b => (initial i a b).1)
      (fun i a => (pairs i a).1) _ (by omega)
  · exact pair_propagate (fun i a b => (initial i a b).2)
      (fun i a => (pairs i a).2) _ (by omega)
end Rowland.Renewal
#print axioms Rowland.Renewal.pair_propagate
#print axioms Rowland.Renewal.criterion
namespace Rowland.Renewal
open OMA.S_oeis_a005434 (a autocorrelation)
open Finset

def counts (n : ℕ) : ℤ := a n

/-- Count the empty border at positive length, and omit the full-length one.
    The other proper borders have lengths n-p, indexed by positive periods p. -/
def signedBorders (n : ℕ) : ℤ :=
  if n = 0 then 0 else
    ∑ S ∈ (Finset.univ.image (@autocorrelation n)),
       (1 + ∑ p ∈ S.erase 0, (-1 : ℤ) ^ (n-p))

def binary (n : ℕ) : ℤ :=
  if h : n = 0 then 1 else
    ∑ i ∈ (range ((n+1)/2)).attach, binary i.val
termination_by n
decreasing_by
  have ht := Finset.mem_range.mp i.property
  omega

abbrev oddCentered := oddSeq signedBorders binary
abbrev evenCentered := evenSeq counts signedBorders binary

theorem rowland_if
    (small : ∀ n, 1 ≤ n → n ≤ 1287 → 0 < rowDiff counts n)
    (initial : ∀ i, 161 ≤ i → i ≤ 711 →
      0 < pref oddCentered i ∧ 0 < pref evenCentered i)
    (pairs : ∀ i, 710 ≤ i →
      0 ≤ src oddCentered i + src oddCentered (i+1) ∧
      0 ≤ src evenCentered i + src evenCentered (i+1))
    (residual : ∀ n, 1288 ≤ n →
      3 * pref (if n % 2 = 1 then oddCentered else evenCentered)
          ((n/4+1)/2) ≤ rowDiff counts n) :
    ∀ n : ℕ, 1 ≤ n → (a (n + 1) : ℤ) - a n < (a (n + 13) : ℤ) - a (n + 12) :=
  criterion counts signedBorders binary small initial pairs residual
end Rowland.Renewal
#print axioms Rowland.Renewal.rowland_if
