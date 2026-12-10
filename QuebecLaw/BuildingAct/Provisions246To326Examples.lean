import QuebecLaw.BuildingAct.Provisions246To326

namespace QuebecLaw.BuildingAct.Provisions246To326Examples

open QuebecLaw.BuildingAct.Provisions246To326

example : ¬ boardFiscalYearEnd False 331 :=
  fun fiscalYear => fiscalYear.1

example : municipalDelegationCommencementGate True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro⟩

example : buildingPenaltyTierFive True True false 7500 :=
  ⟨True.intro, True.intro, rfl⟩

example : ¬ buildingPenaltyNoAccumulation True True True True True 2 :=
  fun rule => (by decide : ¬ 2 ≤ 1) (rule.2 ⟨True.intro, True.intro, True.intro, True.intro⟩)

example : buildingRulingReviewDeadlineGate True True 30 :=
  ⟨True.intro, True.intro, by decide⟩

example : buildingPenaltyRecoveryCertificateGate True True False False True :=
  ⟨True.intro, Or.inl True.intro, Or.inr True.intro⟩

end QuebecLaw.BuildingAct.Provisions246To326Examples
