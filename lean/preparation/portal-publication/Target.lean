import Mathlib

open Matrix MeasureTheory TopologicalSpace

local instance unitaryGroupLocallyCompact (n : Type*) [Fintype n] [DecidableEq n] :
    LocallyCompactSpace (Matrix.unitaryGroup n ℂ) := by
  letI : LocallyCompactSpace (Matrix n n ℂ) :=
    inferInstanceAs (LocallyCompactSpace (n → n → ℂ))
  exact (isClosed_unitary (R := Matrix n n ℂ)).locallyCompactSpace

def wishpool_target_prop : Prop :=
  ∀ (d e t k : ℕ) (_hd : 0 < d) (he : 0 < e) (_ht : 0 < t) (_hk : 0 < k),
    let ancilla : Fin e := ⟨0, he⟩
    let systemHaar : Measure (Matrix.unitaryGroup (Fin d) ℂ) := Measure.haar
    let jointHaar : Measure (Matrix.unitaryGroup (Fin d × Fin e) ℂ) := Measure.haar
    let haarMoment :
        Matrix ((Fin t → Fin d) × (Fin t → Fin d))
          ((Fin t → Fin d) × (Fin t → Fin d)) ℂ :=
      fun r c =>
        ∫ U : Matrix.unitaryGroup (Fin d) ℂ,
          (∏ s : Fin t, U.val (r.1 s) (c.1 s) * star (U.val (r.2 s) (c.2 s)))
          ∂((systemHaar Set.univ)⁻¹ • systemHaar)
    let channelHaarMoment :
        Matrix ((Fin t → Fin d) × (Fin t → Fin d))
          ((Fin t → Fin d) × (Fin t → Fin d)) ℂ :=
      fun r c =>
        ∫ U : Matrix.unitaryGroup (Fin d × Fin e) ℂ,
          (∏ s : Fin t, ∑ j : Fin e,
            U.val (r.1 s, j) (c.1 s, ancilla) *
              star (U.val (r.2 s, j) (c.2 s, ancilla)))
          ∂((jointHaar Set.univ)⁻¹ • jointHaar)
    let depolarizeMoment :
        Matrix ((Fin t → Fin d) × (Fin t → Fin d))
          ((Fin t → Fin d) × (Fin t → Fin d)) ℂ :=
      fun r c => if r.1 = r.2 ∧ c.1 = c.2 then ((d : ℂ) ^ t)⁻¹ else 0
    let hsNormSq (M : Matrix ((Fin t → Fin d) × (Fin t → Fin d))
        ((Fin t → Fin d) × (Fin t → Fin d)) ℂ) : ℝ :=
      ∑ r, ∑ c, Complex.normSq (M r c)
    hsNormSq depolarizeMoment ≤ hsNormSq (channelHaarMoment ^ k) ∧
      hsNormSq (channelHaarMoment ^ k) ≤ hsNormSq haarMoment
