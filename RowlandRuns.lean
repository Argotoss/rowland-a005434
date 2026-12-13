import OMAStatements.S_oeis_a005434

/-! Free extension of a binary autocorrelation by a prescribed least period. -/
namespace Rowland.Free
open OMA.S_oeis_a005434 (a autocorrelation)
open Finset

def stretch {t : ℕ} (u : Fin t → Bool) (k : ℕ) (x : Bool) (i : ℕ) : Bool :=
  if h : i < t then u ⟨i,h⟩
  else if i < t+k then x
  else if h : i-(t+k) < t then u ⟨i-(t+k),h⟩ else false

def Period (n p : ℕ) (w : ℕ → Bool) : Prop :=
  ∀ i, i+p < n → w i = w (i+p)

theorem mem_period {n : ℕ} (w : ℕ → Bool) (p : ℕ) :
    p ∈ autocorrelation (n:=n) (fun i => w i.val) ↔ p < n ∧ Period n p w := by
  simp only [autocorrelation, mem_filter, mem_range, Period]
  constructor
  · rintro ⟨h,e⟩
    exact ⟨h,fun i hi => e ⟨i,by omega⟩ hi⟩
  · rintro ⟨h,e⟩
    exact ⟨h,fun i => e i.val⟩

variable {t k : ℕ} {u : Fin t → Bool}

theorem middle (x : Bool) {i : ℕ} (a : t ≤ i) (b : i < t+k) :
    stretch u k x i = x := by simp [stretch, Nat.not_lt.mpr a,b]

theorem outside (x y : Bool) {i : ℕ} (h : i < t ∨ t+k ≤ i) :
    stretch u k x i = stretch u k y i := by
  rcases h with h | h
  · simp [stretch,h]
  · simp [stretch,Nat.not_lt.mpr h]

/-- At the final central position, traverse two sides of a rectangle of
period shifts. The opposite corner cannot have reversed central colors. -/
theorem crossing {p q : ℕ} {x y : Bool} (hne : x ≠ y) (hk : 0 < k)
    (hp : k ≤ p) (hpt : p < t+k) (hq : 0 < q) (hqt : q ≤ t)
    (a : Period (2*t+k) p (stretch u k x))
    (b : Period (2*t+k) q (stretch u k y)) : False := by
  let i := t+k-1
  have hi : t ≤ i := by unfold i; omega
  have hi' : i < t+k := by unfold i; omega
  have hp' : p ≤ i := by unfold i; omega
  have hl : i-p < t := by omega
  have hr : t+k ≤ i+q := by unfold i; omega
  have r : stretch u k y (i-p+q) = x := by
    calc
      _ = stretch u k y (i-p) := (b _ (by omega)).symm
      _ = stretch u k x (i-p) := outside y x (.inl hl)
      _ = stretch u k x i := by
        simpa only [Nat.sub_add_cancel hp'] using a (i-p) (by omega)
      _ = x := middle x hi hi'
  have s : stretch u k x (i-p+q) = y := by
    calc
      _ = stretch u k x (i+q) := by
        have h := a (i-p+q) (by omega)
        rwa [show i-p+q+p = i+q by omega] at h
      _ = stretch u k y (i+q) := outside x y (.inr hr)
      _ = stretch u k y i := (b i (by omega)).symm
      _ = y := middle y hi hi'
  by_cases h : i-p+q < t ∨ t+k ≤ i-p+q
  · exact hne (r.symm.trans ((outside y x h).trans s))
  · exact hne ((middle (u:=u) (k:=k) (i:=i-p+q) x (by omega) (by omega)).symm.trans s)

theorem choice (u : Fin t → Bool) (ht : 0 < t) (hk : 0 < k) :
    ∃ x, ∀ p, 0 < p → p < t+k → ¬ Period (2*t+k) p (stretch u k x) := by
  by_contra hf
  push Not at hf
  obtain ⟨p,hp,hpt,a⟩ := hf false
  obtain ⟨q,hq,hqt,b⟩ := hf true
  by_cases h : t < p ∧ t < q
  · have h1 := a 0 (by omega)
    have h2 := b 0 (by omega)
    simp only [zero_add] at h1 h2
    rw [middle false (by omega) hpt] at h1
    rw [middle true (by omega) hqt] at h2
    exact Bool.false_ne_true (h1.symm.trans ((outside false true (.inl ht)).trans h2))
  by_cases l : p < k ∧ q < k
  · have h1 := a (t-1) (by omega)
    have h2 := b (t-1) (by omega)
    rw [middle (i:=t-1+p) false (by omega) (by omega)] at h1
    rw [middle (i:=t-1+q) true (by omega) (by omega)] at h2
    exact Bool.false_ne_true (h1.symm.trans ((outside (u:=u) (k:=k) (i:=t-1) false true (.inl (by omega))).trans h2))
  by_cases e : p ≤ q
  · exact crossing (by decide : true ≠ false) hk (by omega) hqt hp (by omega) b a
  · exact crossing (by decide : false ≠ true) hk (by omega) hpt hq (by omega) a b

def shifted (p : ℕ) (s : Finset ℕ) := insert 0 (s.image (p + ·))

theorem extend (u : Fin t → Bool) (hk : 0 < k) :
    ∃ w : Fin (2*t+k) → Bool, autocorrelation w = shifted (t+k) (autocorrelation u) := by
  by_cases ht : 0 < t
  · obtain ⟨x,hx⟩ := choice u ht hk
    refine ⟨fun i => stretch u k x i.val, ?_⟩
    ext p
    rw [mem_period, shifted, mem_insert, mem_image]
    by_cases hz : p = 0
    · subst p
      simp [Period, show 0 < 2*t+k by omega]
    by_cases hs : p < t+k
    · have h : ¬ Period (2*t+k) p (stretch u k x) := hx p (by omega) hs
      simp only [h, and_false, hz, false_or, false_iff]
      rintro ⟨j,_,hj⟩
      omega
    simp only [autocorrelation, mem_filter, mem_range, hz, false_or, Period]
    have right (i : ℕ) (hi : i+p < 2*t+k) :
        stretch u k x (i+p) = u ⟨i+(p-(t+k)),by omega⟩ := by
      simp [stretch,show ¬i+p<t by omega,show ¬i+p<t+k by omega,
        show i+p-(t+k) = i+(p-(t+k)) by omega,
        show i+(p-(t+k))<t by omega]
    constructor
    · rintro ⟨h,e⟩
      refine ⟨p-(t+k),⟨by omega,?_⟩,by omega⟩
      intro i hi
      have g := e i.val (by omega)
      rw [right i.val (by omega)] at g
      simpa only [stretch, dif_pos i.isLt] using g
    · rintro ⟨j,⟨hj,e⟩,rfl⟩
      refine ⟨by omega,fun i hi => ?_⟩
      rw [right i hi]
      have h : i < t := by omega
      simpa [stretch,h] using e ⟨i,h⟩ (by dsimp; omega)
  · have ht0 : t = 0 := by omega
    subst t
    let w : ℕ → Bool := fun i => decide (i = 0)
    refine ⟨fun i => w i.val, ?_⟩
    ext p
    rw [mem_period]
    simp only [shifted, autocorrelation, range_zero, filter_empty, image_empty, insert_empty_eq,
      mem_singleton, mul_zero, zero_add]
    constructor
    · rintro ⟨h,e⟩
      have g := e 0 (by omega)
      simpa [w] using g
    · rintro rfl
      exact ⟨hk,fun i _ => rfl⟩


def spec (t : ℕ) := Finset.univ.image (@autocorrelation t)

theorem shift_mono {n i j : ℕ} (hi : i < n) {s r : Finset ℕ}
    (hs : s ∈ spec i) (h : shifted (n-i) s = shifted (n-j) r) : i ≤ j := by
  by_contra he
  have a : 0 ∈ s := by
    obtain ⟨w,_,rfl⟩ := mem_image.mp hs
    simp [autocorrelation,show 0 < i by omega]
  have b : n-i ∈ shifted (n-i) s :=
    mem_insert_of_mem (mem_image.mpr ⟨0,a,by simp⟩)
  rw [h,shifted,mem_insert,mem_image] at b
  rcases b with b|⟨d,hd,e⟩ <;> omega

theorem shift_injective {p : ℕ} (hp : 0 < p) {s r : Finset ℕ}
    (h : shifted p s = shifted p r) : s = r := by
  have test (u : Finset ℕ) (i : ℕ) : p+i ∈ shifted p u ↔ i ∈ u := by
    simp [shifted,show p ≠ 0 by omega]
  ext i
  rw [←test s i,h,test]

theorem ordinary_lower (n : ℕ) :
    (∑ t ∈ range ((n+1)/2), a t) ≤ a n := by
  let U := (range ((n+1)/2)).sigma (fun t => spec t)
  let f : (Σ _ : ℕ, Finset ℕ) → Finset ℕ := fun x => shifted (n-x.1) x.2
  have inj : Set.InjOn f (↑U : Set (Σ _ : ℕ, Finset ℕ)) := by
    rintro ⟨i,s⟩ h1 ⟨j,r⟩ h2 eq
    change (⟨i,s⟩ : Σ _ : ℕ, Finset ℕ) ∈ U at h1
    change (⟨j,r⟩ : Σ _ : ℕ, Finset ℕ) ∈ U at h2
    simp only [U,mem_sigma,mem_range] at h1 h2
    change shifted (n-i) s = shifted (n-j) r at eq
    have e : i = j := le_antisymm (shift_mono (by omega) h1.2 eq)
      (shift_mono (by omega) h2.2 eq.symm)
    subst j
    rw [shift_injective (by omega) eq]
  have sub : U.image f ⊆ spec n := by
    intro b hb
    obtain ⟨⟨t,s⟩,hs,rfl⟩ := mem_image.mp hb
    simp only [U,mem_sigma,mem_range] at hs
    obtain ⟨v,_,rfl⟩ := mem_image.mp hs.2
    change shifted (n-t) (autocorrelation v) ∈ spec n
    have h : ∀ k, 0 < k → shifted (t+k) (autocorrelation v) ∈ spec (2*t+k) := by
      intro k hk
      obtain ⟨w,hw⟩ := extend v hk
      exact mem_image.mpr ⟨w,mem_univ _,hw⟩
    have g := h (n-2*t) (by omega)
    rw [show t+(n-2*t) = n-t by omega,show 2*t+(n-2*t) = n by omega] at g
    exact g
  have hc := card_le_card sub
  rw [card_image_of_injOn inj] at hc
  simpa only [U,card_sigma,spec,a] using hc

#print axioms Rowland.Free.ordinary_lower
end Rowland.Free
namespace Rowland.Free
open OMA.S_oeis_a005434 (a autocorrelation)
open Finset

/-- A second period below the overlap step is visible entirely on the old prefix. -/
theorem shorter {w : ℕ → Bool} {t p q : ℕ} (a : Period (t+p) p w)
    (hp : p ≤ t) (hq : q < p) :
    Period (t+p) q w ↔ Period t q w ∧ Period t (p-q) w := by
  constructor
  · intro b
    refine ⟨fun i hi => b i (by omega),fun i hi => ?_⟩
    have d := b (i+(p-q)) (by omega)
    rw [show i+(p-q)+q = i+p by omega] at d
    exact (a i (by omega)).trans d.symm
  · rintro ⟨b,c⟩ i hi
    by_cases h : i+q < t
    · exact b i h
    have r := a (i+q-p) (by omega)
    rw [show i+q-p+p=i+q by omega] at r
    refine Eq.trans ?_ r
    by_cases g : i < t
    · have s := c (i+q-p) (by omega)
      rw [show i+q-p+(p-q)=i by omega] at s
      exact s.symm
    · have s := a (i-p) (by omega)
      rw [show i-p+p=i by omega] at s
      refine Eq.trans s.symm ?_
      rw [show i+q-p=i-p+q by omega]
      exact b (i-p) (by omega)

/-- The large periods are the translates of periods of the prefix. -/
theorem above {w : ℕ → Bool} {t p : ℕ} (a : Period (t+p) p w) (r : ℕ) :
    Period (t+p) (p+r) w ↔ Period t r w := by
  constructor
  · intro b i hi
    have c := b i (by omega)
    rw [show i+(p+r)=i+r+p by omega] at c
    exact c.trans (a (i+r) (by omega)).symm
  · intro b i hi
    rw [show i+(p+r)=i+r+p by omega]
    exact (b i (by omega)).trans (a (i+r) (by omega))

def specAt (w : ℕ → Bool) (t : ℕ) :=
  autocorrelation (n:=t) (fun i => w i.val)

def admissible (t p : ℕ) (s : Finset ℕ) : Prop :=
  p ≤ t → (p = t ∨ p ∈ s) ∧ ∀ q, 0 < q → q < p → q ∈ s → p-q ∉ s

theorem overlap_rule {w : ℕ → Bool} {t p : ℕ} (h : Period (t+p) p w) (hle : p ≤ t) :
    (∀ q, 0 < q → q < p → ¬ Period (t+p) q w) ↔ admissible t p (specAt w t) := by
  constructor
  · intro he hpt
    refine ⟨?_,?_⟩
    · by_cases eq : p = t
      · exact Or.inl eq
      · exact Or.inr ((mem_period w p).mpr ⟨by omega, fun i hi => h i (by omega)⟩)
    · intro q hq hqp b c
      have u := (mem_period (n:=t) w q).mp b
      have v := (mem_period (n:=t) w (p-q)).mp c
      exact he q hq hqp ((shorter h hpt hqp).mpr ⟨u.2,v.2⟩)
  · intro he q hq hqp a
    by_cases hpt : p ≤ t
    · have b := (shorter h hpt hqp).mp a
      exact (he hpt).2 q hq hqp ((mem_period w q).mpr ⟨by omega,b.1⟩)
        ((mem_period w (p-q)).mpr ⟨by omega,b.2⟩)
    · exact False.elim (by omega)


theorem translated {w : ℕ → Bool} {t p : ℕ}
    (h : Period (t+p) p w) (hp : 0 < p)
    (least : ∀ q, 0 < q → q < p → ¬ Period (t+p) q w) :
    specAt w (t+p) = shifted p (specAt w t) := by
  ext q
  simp only [specAt, mem_period, shifted, mem_insert, mem_image]
  by_cases z : q = 0
  · subst q
    simp [Period,show 0 < t+p by omega]
  constructor
  · rintro ⟨hl,he⟩
    have le : p ≤ q := by
      by_contra hq
      exact least q (by omega) (by omega) he
    have hh := (above h (q-p)).mp (by rwa [Nat.add_sub_of_le le])
    exact Or.inr ⟨q-p,⟨by omega,hh⟩,by omega⟩
  · rintro (g|⟨r,⟨hr,he⟩,rfl⟩)
    · contradiction
    · exact ⟨by omega,(above h r).mpr he⟩

/-- Prefix words viewed on the natural numbers beyond the final position. -/
def pad {t : ℕ} (u : Fin t → Bool) (i : ℕ) := if h : i < t then u ⟨i,h⟩ else false

theorem pad_spec {t : ℕ} (u : Fin t → Bool) : specAt (pad u) t = autocorrelation u := by
  have eq : (fun i : Fin t => pad u i.val) = u := by
    funext i
    simp [pad]
  exact congrArg autocorrelation eq

theorem append_spec {t p : ℕ} (hp : 0 < p) (u : Fin t → Bool)
    (ad : admissible t p (autocorrelation u)) :
    shifted p (autocorrelation u) ∈ spec (t+p) := by
  by_cases hpt : p ≤ t
  · let w : ℕ → Bool := fun i => if i < t then pad u i else pad u (i-p)
    have old : specAt w t = autocorrelation u := by
      have eq : (fun i : Fin t => w i.val) = u := by funext i; simp [w,pad]
      exact congrArg autocorrelation eq
    have per : Period (t+p) p w := by
      intro i hi
      have il : i < t := by omega
      by_cases it : i+p < t
      · have e := (ad hpt).1.resolve_left (by omega)
        rw [← pad_spec] at e
        have g := ((mem_period (n:=t) (pad u) p).mp e).2 i it
        simpa [w,il,it] using g
      · simp [w,il,it]
    have h := (overlap_rule per hpt).mpr (by rwa [old])
    have e := translated per hp h
    rw [old] at e
    exact mem_image.mpr ⟨(fun i => w i.val),mem_univ _,e⟩
  · have h : ∀ k, 0 < k → shifted (t+k) (autocorrelation u) ∈ spec (2*t+k) := by
      intro k hk
      obtain ⟨w,hw⟩ := extend u hk
      exact mem_image.mpr ⟨w,mem_univ _,hw⟩
    have e := h (p-t) (by omega)
    rw [show t+(p-t) = p by omega,show 2*t+(p-t) = t+p by omega] at e
    exact e


theorem exact_step {n : ℕ} (hn : 0 < n) (s : Finset ℕ) :
    s ∈ spec n ↔ ∃ t p, 0 < p ∧ n = t+p ∧
        ∃ b ∈ spec t, admissible t p b ∧ s = shifted p b := by
  constructor
  · intro hs
    obtain ⟨u,_,rfl⟩ := mem_image.mp hs
    have hex : ∃ p, 0 < p ∧ Period n p (pad u) :=
      ⟨n,hn,fun i hi => by omega⟩
    classical
    let p := Nat.find hex
    have hp : 0 < p := (Nat.find_spec hex).1
    have hpn : p ≤ n := Nat.find_min' hex ⟨hn,fun i hi => by omega⟩
    let t := n-p
    have sum : n = t+p := by unfold t; omega
    have per : Period (t+p) p (pad u) := by
      rw [←sum]
      exact (Nat.find_spec hex).2
    have least : ∀ q, 0 < q → q < p → ¬ Period (t+p) q (pad u) := by
      intro q hq hqp he
      rw [←sum] at he
      exact Nat.find_min hex hqp ⟨hq,he⟩
    refine ⟨t,p,hp,sum,specAt (pad u) t,?_,?_,?_⟩
    · exact mem_image.mpr ⟨(fun i => pad u i.val),mem_univ _,rfl⟩
    · intro he
      exact (overlap_rule per he).mp least he
    · have eq := translated per hp least
      rw [←sum,pad_spec] at eq
      exact eq
  · rintro ⟨t,p,hp,rfl,b,hb,had,rfl⟩
    obtain ⟨u,_,rfl⟩ := mem_image.mp hb
    exact append_spec hp u had

#print axioms Rowland.Free.exact_step
end Rowland.Free
namespace Rowland.Free
open OMA.S_oeis_a005434 (a autocorrelation)
open Finset
open scoped Classical

noncomputable def choicesFor (n t : ℕ) := (spec t).filter (admissible t (n-t))

theorem count_step {n : ℕ} (hn : 0 < n) :
    a n = ∑ t ∈ range n, (choicesFor n t).card := by
  let U := (range n).sigma (choicesFor n)
  let f : (Σ _ : ℕ, Finset ℕ) → Finset ℕ := fun x => shifted (n-x.1) x.2
  have inj : Set.InjOn f (↑U : Set (Σ _ : ℕ, Finset ℕ)) := by
    rintro ⟨i,s⟩ h1 ⟨j,r⟩ h2 eq
    change (⟨i,s⟩ : Σ _ : ℕ, Finset ℕ) ∈ U at h1
    change (⟨j,r⟩ : Σ _ : ℕ, Finset ℕ) ∈ U at h2
    simp only [U,mem_sigma,mem_range,choicesFor,mem_filter] at h1 h2
    change shifted (n-i) s = shifted (n-j) r at eq
    have e : i = j := le_antisymm (shift_mono h1.1 h1.2.1 eq)
      (shift_mono h2.1 h2.2.1 eq.symm)
    subst j
    rw [shift_injective (by omega) eq]
  have cover : U.image f = spec n := by
    ext b
    rw [exact_step hn]
    constructor
    · intro h
      obtain ⟨⟨i,s⟩,hi,rfl⟩ := mem_image.mp h
      simp only [U,mem_sigma,mem_range,choicesFor,mem_filter] at hi
      exact ⟨i,n-i,by omega,by omega,s,hi.2.1,hi.2.2,rfl⟩
    · rintro ⟨i,p,hp,h,s,hs,hb,rfl⟩
      refine mem_image.mpr ⟨⟨i,s⟩,?_,?_⟩
      · simp only [U,mem_sigma,mem_range,choicesFor,mem_filter]
        rw [show n-i=p by omega]
        exact ⟨by omega,hs,hb⟩
      · change shifted (n-i) s = shifted p s
        rw [show n-i=p by omega]
  change (spec n).card = _
  rw [←cover,card_image_of_injOn inj]
  simp only [U,card_sigma]

#print axioms Rowland.Free.count_step
end Rowland.Free
namespace Rowland.Free
open Finset
open OMA.S_oeis_a005434 (a autocorrelation)
def Pos (n : ℕ) (s : Finset ℕ) (p : ℕ) := 0 < p ∧ (p = n ∨ p ∈ s)
def Eligible (n : ℕ) (s : Finset ℕ) (p : ℕ) :=
  Pos n s p ∧ n < p+p ∧ ∀ x y, Pos n s x → Pos n s y → x+y ≠ p

variable {s : Finset ℕ} {n p t w : ℕ}

theorem pos_spec (hs : s ∈ spec n) (q : ℕ) (hq : Pos n s q) : q ≤ n := by
  obtain ⟨u,_,rfl⟩ := mem_image.mp hs
  rcases hq.2 with he | he
  · omega
  · exact Nat.le_of_lt (mem_range.mp (mem_filter.mp he).1)

theorem eligible_iff (hp : 0 < p) (h : p ≤ n) (g : n < p+p) :
    Eligible n s p ↔ admissible n p s := by
  constructor
  · rintro ⟨⟨_,b⟩,_,a⟩ _
    refine ⟨b,?_⟩
    intro q hq hqp h1 h2
    exact a q (p-q) ⟨hq,Or.inr h1⟩ ⟨by omega,Or.inr h2⟩ (by omega)
  · intro ha
    obtain ⟨b,c⟩ := ha h
    refine ⟨⟨hp,b⟩,g,?_⟩
    rintro x y ⟨hx,hx'⟩ ⟨hy,hy'⟩ eq
    apply c x hx (by omega) (hx'.resolve_left (by omega))
    rw [show p-x=y by omega]
    exact hy'.resolve_left (by omega)

theorem pos_shift (hs : s ∈ spec t) (hp : 0 < p) (q : ℕ) :
    Pos (t+p) (shifted p s) q ↔ q=p ∨ ∃ r, Pos t s r ∧ q=p+r := by
  have zero : t=0 ∨ 0 ∈ s := by
    obtain ⟨u,_,rfl⟩ := mem_image.mp hs
    by_cases h : t=0
    · exact Or.inl h
    · exact Or.inr (by simp [autocorrelation, Nat.pos_of_ne_zero h])
  simp only [Pos,shifted,mem_insert,mem_image]
  constructor
  · rintro ⟨hq,eq|eq|⟨r,hr,he⟩⟩
    · by_cases h : t=0
      · exact Or.inl (by omega)
      · exact Or.inr ⟨t,⟨by omega,Or.inl rfl⟩,by omega⟩
    · omega
    · by_cases h : r=0
      · exact Or.inl (by omega)
      · exact Or.inr ⟨r,⟨by omega,Or.inr hr⟩,by omega⟩
  · rintro (eq|⟨r,⟨hr,he|he⟩,eq⟩)
    · rcases zero with h|h
      · exact ⟨by omega,Or.inl (by omega)⟩
      · exact ⟨by omega,Or.inr (Or.inr ⟨0,h,by omega⟩)⟩
    · exact ⟨by omega,Or.inl (by omega)⟩
    · exact ⟨by omega,Or.inr (Or.inr ⟨r,he,by omega⟩)⟩

theorem no_short (hs : s ∈ spec t) (_hp : 0 < p) (had : admissible t p s)
    (q : ℕ) (hq : Pos t s q) (hl : q < p) : t < p+q := by
  by_contra ht
  obtain ⟨u,_,rfl⟩ := mem_image.mp hs
  have H := had (by omega)
  have m := hq.2.resolve_left (by omega)
  apply H.2 q hq.1 hl m
  rw [← pad_spec] at m ⊢
  have b := ((mem_period (n:=t) (pad u) q).mp m).2
  have hp' := H.1.resolve_left (by have := hq.1; omega)
  rw [← pad_spec] at hp'
  have a := ((mem_period (n:=t) (pad u) p).mp hp').2
  apply (mem_period (n:=t) (pad u) (p-q)).mpr
  refine ⟨by have := hq.1; omega,?_⟩
  intro i hi
  by_cases z : i+p<t
  · have c := b (i+(p-q)) (by omega)
    rw [show i+(p-q)+q=i+p by omega] at c
    exact (a i z).trans c.symm
  · have c := a (i-q) (by omega)
    have d := b (i-q) (by omega)
    rw [show i-q+q=i by omega] at d
    rw [show i-q+p=i+(p-q) by omega] at c
    exact d.symm.trans c

def Block (t : ℕ) (s : Finset ℕ) (p w : ℕ) (b : Finset ℕ) :=
  ∀ r, Pos (t+w) b r ↔ (0 < r ∧ r ≤ w ∧ p ∣ r) ∨ ∃ a, Pos t s a ∧ r=w+a

theorem block_eligible {b : Finset ℕ} (hs : s ∈ spec t)
    (he : Eligible t s p) (hw : p ≤ w) (hd : p ∣ w) (hb : Block t s p w b) (r : ℕ) :
    Eligible (t+w) b r ↔ ∃ a, Pos t s a ∧ a ≠ p ∧ r=w+a := by
  have hp := he.1.1
  have ht := he.2.1
  have had := (eligible_iff hp (pos_spec hs p he.1) ht).mp he
  have gap (a : ℕ) (ha : Pos t s a) : t < p+a := by
    by_cases h : a<p
    · exact no_short hs hp had a ha h
    · omega
  have pp := (hb p).mpr (Or.inl ⟨hp,hw,dvd_refl p⟩)
  have tp := pos_spec hs p he.1
  constructor
  · rintro ⟨pr,large,ns⟩
    rcases (hb r).mp pr with ⟨hr,le,div⟩|⟨a,ha,eq⟩
    · have h := Nat.le_of_dvd hr div
      have ne : r≠p := by omega
      exact False.elim (ns p (r-p) pp ((hb _).mpr
        (Or.inl ⟨by omega,by omega,Nat.dvd_sub div (dvd_refl p)⟩)) (by omega))
    · refine ⟨a,ha,?_,eq⟩
      intro c
      exact ns w p ((hb w).mpr (Or.inl ⟨by omega,le_rfl,hd⟩)) pp (by omega)
  · rintro ⟨a,ha,hne,eq⟩
    have ga := gap a ha
    have la := pos_spec hs a ha
    have pa := ha.1
    refine ⟨(hb _).mpr (Or.inr ⟨a,ha,eq⟩),by omega,?_⟩
    intro x y hx hy e
    rcases (hb _).mp hx with ⟨xp,xl,xd⟩|⟨c,hc,xc⟩ <;>
      rcases (hb _).mp hy with ⟨yp,yl,yd⟩|⟨f,hf,yf⟩
    · have d : p ∣ a := (Nat.dvd_add_right hd).mp (by rw [← eq,← e]; exact dvd_add xd yd)
      have := Nat.le_of_dvd pa d
      have := Nat.le_of_dvd (show 0<a-p by omega) (Nat.dvd_sub d (dvd_refl p))
      omega
    · have := Nat.le_of_dvd xp xd
      have := gap f hf
      omega
    · have := Nat.le_of_dvd yp yd
      have := gap c hc
      omega
    · have := gap c hc
      have := hf.1
      omega
end Rowland.Free
#print axioms Rowland.Free.block_eligible

namespace Rowland.Free
open Finset
def Fiber (n p : ℕ) (b : Finset ℕ) :=
  b ∈ spec n ∧ Pos n b p ∧ ∀ q, Pos n b q → p ≤ q

def runs (p : ℕ) (s : Finset ℕ) : ℕ → Finset ℕ
  | 0 => s
  | v+1 => shifted p (runs p s v)

variable {s b : Finset ℕ} {n t p : ℕ}

theorem fiber_step (hp : 0 < p) :
    Fiber (t+p) p b ↔ ∃ s ∈ spec t, admissible t p s ∧ b = shifted p s := by
  constructor
  · rintro ⟨hb,pp,least⟩
    obtain ⟨u,q,hq,eq,s,hs,had,rfl⟩ := (exact_step (by omega) _).mp hb
    have pe : p=q := by
      have l := least q (by rw [eq]; exact (pos_shift hs hq _).mpr (Or.inl rfl))
      rw [eq,pos_shift hs hq] at pp
      rcases pp with h|⟨a,_,h⟩ <;> omega
    obtain rfl : t = u := by omega
    subst q
    exact ⟨s,hs,had,rfl⟩
  · rintro ⟨s,hs,had,rfl⟩
    refine ⟨(exact_step (by omega) _).mpr ⟨t,p,hp,rfl,s,hs,had,rfl⟩,
      (pos_shift hs hp _).mpr (Or.inl rfl),?_⟩
    intro q hq
    rcases (pos_shift hs hp q).mp hq with h|⟨a,_,h⟩ <;> omega

theorem fiber_adm (hp : 0 < p) (ht : p+p ≤ t) (hs : s ∈ spec t) :
    admissible t p s ↔ Fiber t p s := by
  constructor
  · intro h
    refine ⟨hs,⟨hp,(h (by omega)).1⟩,?_⟩
    intro q hq
    by_contra hl
    have := no_short hs hp h q hq (by omega)
    omega
  · rintro ⟨_,a,l⟩ _
    refine ⟨a.2,?_⟩
    intro q hq hqp m
    have := l q ⟨hq,Or.inr m⟩
    omega

theorem fiber_runs (hp : 0 < p) (ht : p ≤ t) (hu : t < p+p) (v : ℕ) :
    Fiber (t+(v+1)*p) p b ↔ ∃ s ∈ spec t, Eligible t s p ∧ b = runs p s (v+1) := by
  induction v generalizing b with
  | zero =>
    simp only [zero_add, one_mul, fiber_step hp, runs, eligible_iff hp ht hu]
  | succ v ih =>
    rw [Nat.succ_mul, ← Nat.add_assoc, fiber_step hp]
    have h : p+p ≤ t+(v+1)*p := by rw [Nat.succ_mul]; omega
    constructor
    · rintro ⟨c,hc,had,rfl⟩
      obtain ⟨s,hs,he,rfl⟩ := ih.mp ((fiber_adm hp h hc).mp had)
      exact ⟨s,hs,he,rfl⟩
    · rintro ⟨s,hs,he,rfl⟩
      have f := (ih (b:=runs p s (v+1))).mpr ⟨s,hs,he,rfl⟩
      exact ⟨_,f.1,(fiber_adm hp h f.1).mpr f,rfl⟩

theorem block_runs (hs : s ∈ spec t) (he : Eligible t s p) (v : ℕ) :
    Block t s p ((v+1)*p) (runs p s (v+1)) := by
  have hp := he.1.1
  have ht := pos_spec hs p he.1
  have hu := he.2.1
  induction v with
  | zero =>
    simp only [zero_add, one_mul]
    intro r
    rw [runs,runs,pos_shift hs hp]
    have j : (0<r ∧ r≤p ∧ p ∣ r) ↔ r=p := by
      constructor
      · rintro ⟨hr,le,div⟩
        exact le_antisymm le (Nat.le_of_dvd hr div)
      · rintro rfl
        exact ⟨hp,le_rfl,dvd_refl _⟩
    rw [j]
  | succ v ih =>
    have f := ((fiber_runs (b:=runs p s (v+1)) hp ht hu v).mpr ⟨s,hs,he,rfl⟩).1
    intro r
    rw [Nat.succ_mul,← Nat.add_assoc,runs,pos_shift f hp]
    constructor
    · rintro (eq|⟨q,hq,eq⟩)
      · exact Or.inl ⟨by omega,by omega,by rw [eq]⟩
      rcases (ih q).mp hq with ⟨qpos,ql,qd⟩|⟨a,ha,e⟩
      · exact Or.inl ⟨by omega,by omega,by rw [eq]; exact dvd_add (dvd_refl p) qd⟩
      · exact Or.inr ⟨a,ha,by omega⟩
    · rintro (⟨hr,le,dv⟩|⟨a,ha,eq⟩)
      · have := Nat.le_of_dvd hr dv
        by_cases e : r=p
        · exact Or.inl e
        exact Or.inr ⟨r-p,(ih _).mpr (Or.inl ⟨by omega,by omega,Nat.dvd_sub dv (dvd_refl p)⟩),by omega⟩
      · exact Or.inr ⟨(v+1)*p+a,(ih _).mpr (Or.inr ⟨a,ha,rfl⟩),by omega⟩

theorem eligible_runs (hs : s ∈ spec t) (he : Eligible t s p) (v r : ℕ) :
    Eligible (t+(v+1)*p) (runs p s (v+1)) r ↔
      ∃ a, Pos t s a ∧ a ≠ p ∧ r=(v+1)*p+a := by
  apply block_eligible hs he _ (dvd_mul_left p _) (block_runs hs he v)
  rw [Nat.succ_mul]
  omega

theorem eligible_ordinary (hs : s ∈ spec t) (h : t<p) (r : ℕ) :
    Eligible (t+p) (shifted p s) r ↔ r=p ∨ ∃ a, Pos t s a ∧ r=p+a := by
  have hp : 0<p := by omega
  have lower (x : ℕ) (hx : Pos (t+p) (shifted p s) x) : p≤x := by
    rcases (pos_shift hs hp x).mp hx with eq|⟨a,_,eq⟩ <;> omega
  rw [←pos_shift hs hp]
  constructor
  · exact fun a => a.1
  · intro pr
    have l := lower r pr
    have u := pos_spec ((exact_step (n:=t+p) (by omega) _).mpr
      ⟨t,p,hp,rfl,s,hs,(fun ht => by omega),rfl⟩) r pr
    refine ⟨pr,by omega,?_⟩
    intro x y hx hy
    have := lower x hx
    have := lower y hy
    omega
end Rowland.Free
#print axioms Rowland.Free.fiber_runs
#print axioms Rowland.Free.eligible_runs
#print axioms Rowland.Free.eligible_ordinary

namespace Rowland.Free
open Finset
open scoped Classical
theorem runs_inj {p : ℕ} (hp : 0 < p) (v : ℕ) :
    Function.Injective (fun s => runs p s v) := by
  induction v with
  | zero => exact fun _ _ h => h
  | succ v ih =>
    intro s t h
    exact ih (shift_injective hp h)

theorem count_runs {t p : ℕ} (hp : 0 < p) (ht : p ≤ t) (hu : t < p+p) (v : ℕ) :
    ((spec (t+(v+1)*p)).filter (Fiber (t+(v+1)*p) p)).card =
    ((spec t).filter (fun s => Eligible t s p)).card := by
  have eq : ((spec t).filter (fun s => Eligible t s p)).image
      (fun s => runs p s (v+1)) =
      (spec (t+(v+1)*p)).filter (Fiber (t+(v+1)*p) p) := by
    ext b
    simp only [mem_image,mem_filter]
    constructor
    · rintro ⟨s,⟨hs,he⟩,rfl⟩
      have f := (fiber_runs (b:=runs p s (v+1)) hp ht hu v).mpr ⟨s,hs,he,rfl⟩
      exact ⟨f.1,f⟩
    · intro h
      obtain ⟨s,hs,he,eq⟩ := (fiber_runs hp ht hu v).mp h.2
      exact ⟨s,⟨hs,he⟩,eq.symm⟩
  rw [←eq,card_image_of_injective _ (runs_inj hp (v+1))]
end Rowland.Free
#print axioms Rowland.Free.count_runs
