import QuebecLaw.LandUsePlanning.Provisions406To450

open QuebecLaw.LandUsePlanning.Provisions406To450

example : referendumApplicationValid 21 11 8 True True :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩

example : ¬ referendumApplicationValid 22 11 8 True True := by
  simp [referendumApplicationValid]

example : ¬ referendumApplicationValid 22 12 9 True True := by
  simp [referendumApplicationValid]

example : conformityDispositionCompliant 120 True True False False .refuseOpinion :=
  ⟨by decide, trivial, id, id⟩

example : ¬ conformityCertificateIssuable True False False True False :=
  fun h => h.2.2 trivial

example : ¬ minorExemptionGrantGate True True False True False :=
  fun h => h.2.2 (Or.inr (Or.inl trivial))

example : ¬ rcmExemptionReviewAvailable True False True 91 := by
  simp [rcmExemptionReviewAvailable]
