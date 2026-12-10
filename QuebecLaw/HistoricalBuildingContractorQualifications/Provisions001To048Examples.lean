import QuebecLaw.HistoricalBuildingContractorQualifications.Provisions001To048

namespace QuebecLaw.HistoricalBuildingContractorQualifications.Provisions001To048

example : historicalApplicability True 19920131 False :=
  ⟨trivial, Or.inl (by decide)⟩

example : ¬ historicalApplicability True 19920201 False :=
  fun h => h.2.elim (by decide) False.elim

example : historicalApplicability True 19920301 True :=
  ⟨trivial, Or.inr trivial⟩

example : ¬ contractorInScope (historicalApplicability True 19920301 False) True True :=
  fun h => h.1.2.elim (by decide) False.elim

example : governmentMayExcludeWork True True 5000 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ governmentMayExcludeWork True True 5001 :=
  fun h => (by decide : ¬ 5001 ≤ 5000) h.2.2

example : ¬ quorumMinimumMet True True True 2 2 :=
  fun h => (by decide : ¬ 3 ≤ 2) (h.2.2.2 trivial)

example : decisionTimely True True True 30 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ presumedContractor True True True True :=
  fun h => h.2.2.2 trivial

example : entityHasQualifiedManager True True (· = 2) (· = 2) :=
  ⟨trivial, trivial, 2, rfl, rfl⟩

example : replacementTimely True True 89 3 :=
  ⟨trivial, fun _ => by decide, fun h => False.elim (h trivial)⟩

end QuebecLaw.HistoricalBuildingContractorQualifications.Provisions001To048
