import Mathlib

/-- The coefficient for a word of length `N`, using the same matrix tuple at every site. -/
noncomputable def umpsTraceWord (D d N : ℕ) (M : Fin d → Matrix (Fin D) (Fin D) ℂ)
    (i : Fin N → Fin d) : ℂ :=
  ((List.ofFn fun k => M (i k)).prod).trace

/-- The image of the periodic uniform matrix product state parametrization. -/
noncomputable def umpsTraceImage (D d N : ℕ) : Set ((Fin N → Fin d) → ℂ) :=
  Set.range (umpsTraceWord D d N)

/-- Krull dimension of the coordinate ring of the Zariski closure. -/
noncomputable def umpsVarietyDim {σ : Type*} (s : Set (σ → ℂ)) : WithBot ℕ∞ :=
  ringKrullDim (MvPolynomial σ ℂ ⧸ MvPolynomial.vanishingIdeal ℂ s)

/-- Czapliński–Michałek–Seynnaeve, Conjecture 2.14 in arXiv:1904.07563v1. -/
def wishpool_target_prop : Prop :=
  ∀ D d N : ℕ, 0 < D → 0 < d → 0 < N →
    umpsVarietyDim (umpsTraceImage D d N) =
      ((min ((d - 1) * D ^ 2 + 1)
        (Module.finrank ℂ ((LinearMap.funLeft ℂ ℂ
          (fun i : Fin N → Fin d => i ∘ finRotate N)).fixedSubmodule)) : ℕ) : WithBot ℕ∞)
