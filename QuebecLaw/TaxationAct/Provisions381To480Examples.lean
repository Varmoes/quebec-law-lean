import QuebecLaw.TaxationAct.Provisions381To480

namespace QuebecLaw.TaxationAct.Provisions381To480

example : ordinaryEmployeeSecurityBenefit True 1000 600 50 350 := by
  unfold ordinaryEmployeeSecurityBenefit
  decide

example : ¬ ordinaryEmployeeSecurityBenefit False 1000 600 50 350 := by
  unfold ordinaryEmployeeSecurityBenefit
  decide

example : mutualFundTrustCorporateNonArmLengthGate True False 5 10 := by
  unfold mutualFundTrustCorporateNonArmLengthGate
  decide

example : ¬ mutualFundTrustCorporateNonArmLengthGate True False 4 10 := by
  unfold mutualFundTrustCorporateNonArmLengthGate
  decide

example : ordinaryMealDeductionTravelMinimum True True False 12 := by
  unfold ordinaryMealDeductionTravelMinimum
  decide

example : ¬ ordinaryMealDeductionTravelMinimum True True False 11 := by
  unfold ordinaryMealDeductionTravelMinimum
  decide

example : ordinaryMealDeductionTravelMinimum True False True 1 := by
  unfold ordinaryMealDeductionTravelMinimum
  decide

example : tradespersonToolDeductionCap True True 1800 300 1000 := by
  unfold tradespersonToolDeductionCap
  decide

example : ¬ tradespersonToolDeductionCap True True 1800 300 1001 := by
  unfold tradespersonToolDeductionCap
  decide

example : toolCostReductionFormula True 100 20 100 80 := by
  unfold toolCostReductionFormula
  decide

end QuebecLaw.TaxationAct.Provisions381To480
