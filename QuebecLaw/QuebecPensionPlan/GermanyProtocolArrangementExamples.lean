import QuebecLaw.QuebecPensionPlan.GermanyProtocolArrangement

namespace QuebecLaw.QuebecPensionPlan.GermanyProtocolArrangement

example : ordinaryVoluntaryGermanInsurance ⟨True⟩ True True True False 60 :=
  ⟨True.intro, True.intro, True.intro, True.intro, Or.inl (by decide)⟩

example : ¬ ordinaryVoluntaryGermanInsurance ⟨True⟩ True True True False 59 := by
  intro h
  cases h.2.2.2.2 with
  | inl hMonths => exact (by decide : ¬ 60 ≤ 59) hMonths
  | inr hLegacy => exact hLegacy

example : germanDeemedWorkLocationForArticle9 ⟨True⟩ True none 4 4 :=
  ⟨True.intro, True.intro, rfl⟩

example : germanDeemedWorkLocationForArticle10 ⟨True⟩ True (some 2) 4 2 :=
  ⟨True.intro, True.intro, rfl⟩

example : ¬ secondmentCertificateCap ⟨True⟩ True 61 := by
  intro h
  exact (by decide : ¬ 61 ≤ 60) h.2.2

example : synchronizedArrangementTerm ⟨True⟩ 2 2 36 36 :=
  ⟨True.intro, rfl, rfl⟩

end QuebecLaw.QuebecPensionPlan.GermanyProtocolArrangement
