import QuebecLaw.AgriculturalLand.AgriculturalLand2025Transitions

namespace QuebecLaw.AgriculturalLand.AgriculturalLand2025Transitions

example : excludedFromPendingApplication .s65_1 True := trivial

example : appliesToPendingApplication .s59_3 True False := ⟨trivial, id⟩

example : preAssentDecisionClock 20250324 = some (20250325, 5) := by decide

example : preAssentDecisionClock 20250325 = none := by decide

example : mayRejectExclusionForAvailableArea True False True := ⟨trivial, id, trivial⟩

example : amendedInclusionOrExclusionRuleApplies True True := ⟨trivial, trivial⟩

example : permitExtensionYears 20250324 true true = 1 := by decide

example : permitExtensionYears 20250325 true true = 0 := by decide

example : transitionalInvestmentFundProhibition 20241205 True True := ⟨by decide, trivial, trivial⟩

example : ¬ transitionalInvestmentFundProhibition 20241204 True True :=
  fun h => (by decide : ¬ retroactiveEffect ≤ 20241204) h.1

example : useDeemedConsistent True False True := ⟨trivial, id, trivial⟩

example : exemptFromSection101_2 False False True := Or.inr (Or.inr trivial)

example : constructionStartWindow true = some (20250325, 5) := by decide

example : retroactiveProvisionEffect .s105_5 = 20241205 := rfl

example : retroactiveProvisionEffect .scheduleB = 20241205 := rfl

example : commencement .general none = some 20250325 := rfl

example : commencement .firstRegulation79_0_1 none = none := rfl

end QuebecLaw.AgriculturalLand.AgriculturalLand2025Transitions
