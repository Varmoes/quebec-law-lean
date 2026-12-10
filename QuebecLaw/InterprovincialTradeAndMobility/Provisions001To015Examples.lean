import QuebecLaw.InterprovincialTradeAndMobility.Provisions001To015

namespace QuebecLaw.InterprovincialTradeAndMobility.Provisions001To015

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : additionalGoodsRequirementDisapplied verified .containerCapacity True True False False := by
  simp [additionalGoodsRequirementDisapplied, verified]

example : ¬ additionalGoodsRequirementDisapplied verified .containerCapacity True True False True := by
  simp [additionalGoodsRequirementDisapplied]

example : ¬ generalMobilityDivisionApplies verified True True := by simp [generalMobilityDivisionApplies]

example : ¬ recognitionWithoutMaterialAdditionalRequirements verified True False True False := by
  simp [recognitionWithoutMaterialAdditionalRequirements]

example : ¬ additionalRequirementsAfterNonPracticeAvailable verified True True False := by
  simp [additionalRequirementsAfterNonPracticeAvailable]

example : recognitionFeeWithinAdditionalCost verified 120 100 20 := by
  simp [recognitionFeeWithinAdditionalCost, verified]

example : ¬ recognitionFeeWithinAdditionalCost verified 121 100 20 := by
  simp [recognitionFeeWithinAdditionalCost]

example : ¬ recognitionDecisionRequirementsMet unverified True True True 10 10 := by
  simp [recognitionDecisionRequirementsMet, unverified]

example : administrationAssigned verified .professionalMobilityDivisionII .professionalCodeAndOrderActs := by
  simp [administrationAssigned, responsibleMinister, verified]

end QuebecLaw.InterprovincialTradeAndMobility.Provisions001To015
