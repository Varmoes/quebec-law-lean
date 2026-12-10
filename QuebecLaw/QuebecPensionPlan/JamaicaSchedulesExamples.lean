import QuebecLaw.QuebecPensionPlan.JamaicaSchedules

namespace QuebecLaw.QuebecPensionPlan.JamaicaSchedules

example : secondmentContinuesOriginalCoverage ⟨True⟩ True False 36 :=
  ⟨True.intro, True.intro, Or.inl (by decide)⟩

example : ¬ secondmentContinuesOriginalCoverage ⟨True⟩ True False 37 := by
  intro h
  cases h.2.2 with
  | inl within => exact (by decide : ¬ 37 ≤ 36) within
  | inr extended => exact extended.2

example : internationalTransportApplicableLaw ⟨True⟩ true true
    .quebec .jamaica .jamaica .quebec :=
  ⟨True.intro, rfl⟩

example : timelyCrossBorderPresentation ⟨True⟩ True True 20 20 :=
  ⟨True.intro, True.intro, True.intro, rfl⟩

example : ¬ deemedMatchingClaim ⟨False⟩ True True False := by
  intro h
  exact h.1

example : synchronizedArrangementStatus ⟨True⟩ 50 50 True True :=
  ⟨True.intro, rfl, id⟩

end QuebecLaw.QuebecPensionPlan.JamaicaSchedules
