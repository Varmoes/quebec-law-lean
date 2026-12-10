import QuebecLaw.TaxationApplication.Provisions068To134

namespace QuebecLaw.TaxationApplication.Provisions068To134

example : continuousCapitalPropertyMedianCost 100 200 140 = 140 := by decide
example : partnershipInterestMedianCost 175 175 350 = 175 := by decide
example : partnershipInterestEquityAmount 40 10 3 70 = -17 := by decide

example : outstandingDebtDeemedPrincipal 160 120 = 120 := rfl

example : creditUnionDepreciationRatio 25 1000 1 (legacyDepreciationRate .building) := by
  simp [creditUnionDepreciationRatio, legacyDepreciationRate]

example : ¬ separatelyDepreciatedBuildingImprovement 10000 := by
  simp [separatelyDepreciatedBuildingImprovement]

example : ¬ repurchaseContinuationGate True True True 31 := by
  simp [repurchaseContinuationGate]

example : legacyRrspRefundTaxRatio 9 100 := by
  simp [legacyRrspRefundTaxRatio]

example : ¬ inApplicableEdition False (retroactiveRegulationGate True 1972) := by
  simp [inApplicableEdition]

end QuebecLaw.TaxationApplication.Provisions068To134
