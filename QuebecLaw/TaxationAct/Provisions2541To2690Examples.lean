import QuebecLaw.TaxationAct.Provisions2541To2690

namespace QuebecLaw.TaxationAct.Provisions2541To2690

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : unitTrustSurrenderableUnitsRoute applies True True True 95 100 := by
  simp [unitTrustSurrenderableUnitsRoute, applies]

example : ¬ unitTrustSurrenderableUnitsRoute applies True True True 94 100 := by
  simp [unitTrustSurrenderableUnitsRoute, applies]

example : ¬ beneficiaryAmountPayable inapplicable True True True := by
  simp [beneficiaryAmountPayable, inapplicable]

example : eligibleTrustGainsCeiling applies True 700 900 800 100 := by
  simp [eligibleTrustGainsCeiling, applies, Nat.min_def]

example : siftWindupDistributionRoute applies True False True False False := by
  simp [siftWindupDistributionRoute, applies]

example : ¬ siftWindupDistributionRoute applies True False True True False := by
  simp [siftWindupDistributionRoute, applies]

example : employeeBenefitPlanDistributionCost applies True 20 35 20 30 35 := by
  simp [employeeBenefitPlanDistributionCost, applies, Nat.max_def]

example : ¬ fractionalShareSubstituteValueCap applies True True True 201 300 := by
  simp [fractionalShareSubstituteValueCap, applies, Nat.min_def]

end QuebecLaw.TaxationAct.Provisions2541To2690
