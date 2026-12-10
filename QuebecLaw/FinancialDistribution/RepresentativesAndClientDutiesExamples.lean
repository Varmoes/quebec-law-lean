import QuebecLaw.FinancialDistribution.RepresentativesAndClientDuties

open QuebecLaw.FinancialDistribution.RepresentativesAndClientDuties

example : claimsAdjuster .french True True True False False False :=
  ⟨trivial, trivial, id, Or.inl trivial⟩

example : ¬ claimsAdjuster .english True True True False False False :=
  fun h => h.2.2.2.2.1

example : supervisedTechnologyExclusion True True True False False True True 7500 :=
  ⟨trivial, trivial, trivial, trivial, Or.inr (Or.inr ⟨trivial, by decide⟩)⟩

example : ¬ supervisedTechnologyExclusion True True True False False True True 7501 := by
  simp [supervisedTechnologyExclusion]

example : simultaneousInsuranceRescissionAvailable 10 True True False :=
  ⟨trivial, trivial, by decide, id⟩

example : ¬ simultaneousInsuranceRescissionAvailable 10 True True True :=
  fun h => h.2.2.2 trivial

example : ¬ insuranceAdviceCompliant True True True False :=
  fun h => h.2.2 trivial
