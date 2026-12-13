import OMAStatements.S_oeis_a005434

/-!
A short-period bound for the Rowland difference, with a variable block cutoff.
Source of the underlying definitions: OEIS A005434 and the Left to Solve statement.
The phase observation is related to Brean0's R1 and jiyongparkphysics's divisor
transform. This file uses a direct injectivity argument on finite words.
-/
namespace Rowland
open OMA.S_oeis_a005434 (a autocorrelation)
open Finset

def spectra (n : ℕ) := Finset.univ.image (@autocorrelation n)
def leastP (n : ℕ) (s : Finset ℕ) := (insert n (s.erase 0)).min' (by simp)

theorem least_pos {n : ℕ} (hn : 0 < n) (s : Finset ℕ) : 0 < leastP n s := by
  have h : leastP n s ∈ insert n (s.erase 0) := min'_mem _ _
  rw [mem_insert, mem_erase] at h
  rcases h with e|⟨e,_⟩ <;> omega

theorem least_mem {n p : ℕ} {s : Finset ℕ} (h : leastP n s = p) (hpn : p < n) : p ∈ s := by
  have hm : leastP n s ∈ insert n (s.erase 0) := min'_mem _ _
  rw [h, mem_insert, mem_erase] at hm
  exact (hm.resolve_left (by omega)).2

theorem long_shift {n p : ℕ} {w : Fin n → Bool}
    (hp : 0 < p) (hmin : leastP n (autocorrelation w) = p)
    (hpn : p < n) (q : ℕ) (hq : q+p ≤ n) :
    q ∈ autocorrelation w ↔ p ∣ q := by
  have step := (mem_filter.mp (least_mem hmin hpn)).2
  induction q using Nat.strong_induction_on with
  | h q ih =>
    by_cases small : q < p
    · by_cases z : q = 0
      · subst q
        simp [autocorrelation, show 0 < n by omega]
      · have ge : q ∉ autocorrelation w := by
          intro h
          have e : leastP n (autocorrelation w) ≤ q :=
            min'_le _ _ (mem_insert_of_mem (mem_erase.mpr ⟨z,h⟩))
          omega
        simp [ge, Nat.not_dvd_of_pos_of_lt (by omega : 0 < q) small]
    · have eq : q - p + p = q := by omega
      have hd : p ∣ q - p ↔ p ∣ q := by
        constructor
        · intro h
          rw [← eq]
          exact Nat.dvd_add h (dvd_refl _)
        · exact fun h => Nat.dvd_sub h (dvd_refl _)
      have prev := ih (q-p) (by omega) (by omega)
      refine Iff.trans ?_ (Iff.trans prev hd)
      simp only [autocorrelation,mem_filter,mem_range]
      constructor
      · rintro ⟨_,h⟩
        refine ⟨by omega, fun j hj => ?_⟩
        by_cases fit : j.val + q < n
        · refine (h j fit).trans ?_
          have e := step ⟨j.val+(q-p),hj⟩ (by simp only; omega)
          simpa only [Nat.add_assoc,eq] using e.symm
        · have lo : p ≤ j.val := by omega
          let i : Fin n := ⟨j.val-p,by omega⟩
          have hi : i.val + p = j.val := by simp [i, Nat.sub_add_cancel lo]
          have he : i.val + q = j.val + (q-p) := by omega
          have ei := step i (by omega)
          have ej := h i (by omega)
          exact (show w j = w i by simpa only [hi, Fin.eta] using ei.symm).trans
            (by simpa only [he] using ej)
      · rintro ⟨_,h⟩
        refine ⟨by omega, fun j hj => ?_⟩
        have fit : j.val + (q-p) < n := by omega
        refine (h j fit).trans ?_
        have e := step ⟨j.val+(q-p),fit⟩ (by simp only; omega)
        simpa only [Nat.add_assoc,eq] using e

def trim (k : ℕ) (s : Finset ℕ) := (s.filter fun q => k ≤ q).image fun q => q-k

theorem trim_mem {s : Finset ℕ} {k q : ℕ} : q ∈ trim k s ↔ q+k ∈ s := by
  simp only [trim, mem_image, mem_filter]
  constructor
  · rintro ⟨i,⟨h,hi⟩,e⟩
    rwa [show q+k=i by omega]
  · intro h
    exact ⟨q+k,⟨h,by omega⟩,by omega⟩

theorem trim_spec {n k : ℕ} (w : Fin n → Bool) (hk : k ∈ autocorrelation w) :
    trim k (autocorrelation w) ∈ spectra (n-k) := by
  let v : Fin (n-k) → Bool := fun i => w ⟨i.val,by omega⟩
  apply mem_image.mpr
  refine ⟨v,mem_univ _,?_⟩
  ext q
  rw [trim_mem]
  have step := (mem_filter.mp hk).2
  simp only [autocorrelation,mem_filter,mem_range]
  constructor
  · rintro ⟨_,h⟩
    refine ⟨by omega,fun j hj => ?_⟩
    have e := step ⟨j.val+q,by omega⟩ (by simp only; omega)
    rw [← Nat.add_assoc] at hj
    have hj' : j.val + q < n-k := by omega
    exact (h ⟨j.val, by omega⟩ hj').trans (by simpa only [Nat.add_assoc] using e)
  · rintro ⟨_,h⟩
    refine ⟨by omega,fun j hj => ?_⟩
    have eq := h ⟨j.val,by omega⟩ (by simp only; omega)
    have e := step ⟨j.val+q,by omega⟩ (by simp only; omega)
    exact eq.trans (by simpa only [Nat.add_assoc] using e.symm)

/-- Remove whole blocks while retaining the last partial block and one full copy. -/
theorem compress {n p : ℕ} (hp : 0 < p) (hpn : 2*p ≤ n) :
    ((spectra n).filter fun s => leastP n s = p).card ≤ a (p+n%p) := by
  let k := n-(p+n%p)
  have rem := Nat.mod_lt n hp
  have fit : k+p ≤ n := by unfold k; omega
  have kd : p ∣ k := by
    have e : k = (n - n%p) - p := by unfold k; omega
    rw [e]
    exact Nat.dvd_sub (Nat.dvd_sub_mod n) (dvd_refl _)
  have early : ∀ s ∈ (spectra n).filter (fun s => leastP n s = p),
      ∀ q ≤ k, q ∈ s ↔ p ∣ q := by
    intro s hs q hq
    obtain ⟨hu,hmin⟩ := mem_filter.mp hs
    obtain ⟨w,_,rfl⟩ := mem_image.mp hu
    exact long_shift hp hmin (by omega) q (by omega)
  change _ ≤ (spectra (p+n%p)).card
  apply card_le_card_of_injOn (trim k)
  · intro s hs
    have h := (early s hs k le_rfl).mpr kd
    obtain ⟨w,_,rfl⟩ := mem_image.mp (mem_filter.mp hs).1
    rw [show p+n%p=n-k by unfold k; omega]
    exact trim_spec w h
  · intro s hs t ht he
    ext q
    by_cases h : q ≤ k
    · exact (early s hs q h).trans (early t ht q h).symm
    · have eq : q-k+k=q := by omega
      have hh : q-k ∈ trim k s ↔ q-k ∈ trim k t := by rw [he]
      simpa only [trim_mem,eq] using hh

def tailCount (m n : ℕ) := ((spectra n).filter fun s => leastP n s ≤ m).card
def cost (m n : ℕ) := ∑ p ∈ Icc 1 m, a (p+n%p)
def retained (m n : ℕ) := ((spectra n).filter fun s => ¬ leastP n s ≤ m).card

theorem tail_bound {n m : ℕ} (hn : 0 < n) (hm : 2*m ≤ n) :
    tailCount m n ≤ cost m n := by
  have partition := sum_card_fiberwise_eq_card_filter (spectra n) (Icc 1 m) (leastP n)
  have e : (spectra n).filter (fun s => leastP n s ∈ Icc 1 m) =
      (spectra n).filter (fun s => leastP n s ≤ m) := by
    apply filter_congr
    intro s _
    rw [mem_Icc,and_iff_right (show 1 ≤ leastP n s from least_pos hn s)]
  rw [e] at partition
  unfold cost tailCount
  rw [← partition]
  apply sum_le_sum
  intro p h
  obtain ⟨lo,hi⟩ := mem_Icc.mp h
  exact compress lo (by omega)

def diff (f : ℕ → ℕ) (n : ℕ) : ℤ :=
  (f (n+13) : ℤ) - f (n+12) - f (n+1) + f n

theorem lower_bound (m : ℕ → ℕ) (hm : ∀ i, 2*m i ≤ i) (n : ℕ) :
    diff (fun i => retained (m i) i) n - cost (m (n+12)) (n+12) -
      cost (m (n+1)) (n+1) ≤ diff a n := by
  have E (i : ℕ) : a i = tailCount (m i) i + retained (m i) i :=
    (card_filter_add_card_filter_not (s:=spectra i) (fun s => leastP i s ≤ m i)).symm
  have h := tail_bound (by omega : 0 < n+12) (hm (n+12))
  have g := tail_bound (by omega : 0 < n+1) (hm (n+1))
  simp only [diff]
  rw [E (n+13),E (n+12),E (n+1),E n]
  omega

theorem sufficient (h : ∀ n : ℕ, 1 ≤ n →
    (cost ((n+12)/13) (n+12) : ℤ) + cost ((n+1)/13) (n+1) <
      diff (fun i => retained (i/13) i) n) :
    ∀ n : ℕ, 1 ≤ n → (a (n+1) : ℤ) - a n < (a (n+13) : ℤ) - a (n+12) := by
  intro n hn
  have e := lower_bound (fun i => i/13) (by intro i; omega) n
  have g := h n hn
  unfold diff at e g
  omega
end Rowland
