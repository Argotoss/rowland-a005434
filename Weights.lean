import Mathlib
namespace Rowland

/-- Order left at a primitive d-th root after the two finite differences. -/
def leftover (h d x y z : ℕ) :=
  ((if d ∣ x then 1 else 0) + (if d ∣ y then 1 else 0) +
    (if d ∣ z then 1 else 0) : ℕ) -
  ((if d ∣ h then 1 else 0) + (if d ∣ 12 then 1 else 0))

/-- The only possible obstruction for the one-step difference is a double pole at -1. -/
theorem critical {h d x y z : ℕ} (hh : h = 1 ∨ h = 2)
    (hd : 1 ≤ d) (hx : 2 ≤ x) (hy : x + 1 ≤ y) (hz : x + y + 1 ≤ z)
    (bad : 1+x+y+z ≤ 4 * 2 ^ leftover h d x y z) :
    h = 1 ∧ d = 2 ∧ x = 2 ∧ y = 4 ∧ z = 8 := by
  have le : leftover h d x y z ≤ 3 := by unfold leftover; split_ifs <;> omega
  have big : 2 ≤ leftover h d x y z := by
    by_contra hb
    have hu : leftover h d x y z = 0 ∨ leftover h d x y z = 1 := by omega
    rcases hu with hu|hu <;> rw [hu] at bad <;> norm_num at bad <;> omega
  have bound : d ≤ y := by
    by_contra he
    have a : ¬d ∣ x := Nat.not_dvd_of_pos_of_lt (by omega) (by omega)
    have b : ¬d ∣ y := Nat.not_dvd_of_pos_of_lt (by omega) (by omega)
    unfold leftover at big
    simp only [if_neg a,if_neg b] at big
    split_ifs at big <;> omega
  rcases (show leftover h d x y z = 2 ∨ leftover h d x y z = 3 by omega) with e|e
  · rw [e] at bad
    norm_num at bad
    have : d ≤ 5 := by omega
    interval_cases d <;> rcases hh with rfl|rfl <;> unfold leftover at e <;>
      simp only [Nat.dvd_iff_mod_eq_zero] at e <;> split_ifs at e <;> omega
  · rw [e] at bad
    norm_num at bad
    have hx' : d ∣ x := by
      by_contra a
      unfold leftover at e
      rw [if_neg a] at e
      split_ifs at e <;> omega
    have : d ≤ 7 := (Nat.le_of_dvd (by omega : 0 < x) hx').trans (by omega)
    interval_cases d <;> unfold leftover at e <;>
      simp only [Nat.dvd_iff_mod_eq_zero] at e <;> split_ifs at e <;> omega
end Rowland
#print axioms Rowland.critical
namespace Rowland

/-- If the final prepend is free the only critical weights are 1, 2, 4. -/
theorem criticalFree {h d y z : ℕ}
    (hd : 1 ≤ d) (hy : 2 ≤ y) (hz : y + 2 ≤ z)
    (bad : 2+y+z ≤ 4 * 2 ^ leftover h d 1 y z) :
    y = 2 ∧ z = 4 := by
  by_cases h1 : d = 1
  · subst d
    simp [leftover] at bad
    omega
  have a : ¬d ∣ 1 := Nat.not_dvd_of_pos_of_lt (by omega) (by omega)
  have le : leftover h d 1 y z ≤ 2 := by unfold leftover; rw [if_neg a]; split_ifs <;> omega
  rcases (show leftover h d 1 y z = 0 ∨ leftover h d 1 y z = 1 ∨
      leftover h d 1 y z = 2 by omega) with e|e|e
  · rw [e] at bad; norm_num at bad; omega
  · rw [e] at bad; norm_num at bad; omega
  · rw [e] at bad
    norm_num at bad
    have dy : d ∣ y := by
      by_contra b
      unfold leftover at e
      rw [if_neg a, if_neg b] at e
      split_ifs at e; omega
    have : d ≤ 6 := (Nat.le_of_dvd (by omega : 0 < y) dy).trans (by omega)
    have dz : d ∣ z := by
      by_contra b
      unfold leftover at e
      rw [if_neg a, if_neg b] at e
      split_ifs at e; omega
    have nd : ¬d ∣ 12 := by
      intro b
      unfold leftover at e
      rw [if_neg a, if_pos b] at e
      split_ifs at e; omega
    interval_cases d <;> omega
end Rowland
#print axioms Rowland.criticalFree
