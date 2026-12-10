import QuebecLaw.MunicipalCode.Provisions1396To1440

namespace QuebecLaw.MunicipalCode.Provisions1396To1440

example : ¬ deferredPaymentDecisionSatisfied False True True := by
  simp [deferredPaymentDecisionSatisfied]

example : ¬ certifiedLandStatementMayBeObtained 100000 True := by
  simp [certifiedLandStatementMayBeObtained]

example : certifiedLandStatementMayBeObtained 100001 True := by
  simp [certifiedLandStatementMayBeObtained]

example : municipalPurchaseRedemptionBase 200 17 = 23700 := by decide

example : ¬ taxSaleDeedEntitlement True True False True False True := by
  simp [taxSaleDeedEntitlement]

example : taxSaleDeedEntitlement True True False True True True := by
  simp [taxSaleDeedEntitlement]

example : nonexistentPropertyInterestYearLimit 4 = 3 := by decide

example : judicialDiscontinuanceExceptionApplies True 10 := by
  simp [judicialDiscontinuanceExceptionApplies]

example : ¬ thirdPersonRedemptionAllowed True True True := by
  simp [thirdPersonRedemptionAllowed]

end QuebecLaw.MunicipalCode.Provisions1396To1440
