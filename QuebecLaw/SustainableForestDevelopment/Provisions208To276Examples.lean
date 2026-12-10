import QuebecLaw.SustainableForestDevelopment.Provisions208To276

namespace QuebecLaw.SustainableForestDevelopment.Provisions208To276

example : ¬ forestFireActivityRequiresPermit True True true := by
  simp [forestFireActivityRequiresPermit]

example : ¬ forestProtectionExpensesChargedToOperator True true := by
  simp [forestProtectionExpensesChargedToOperator]

example : ¬ judicialSaleDeterioratingTimberGate True True False 1 := by
  simp [judicialSaleDeterioratingTimberGate]

example : timberOrdinaryRetentionWindow 120 := by
  simp [timberOrdinaryRetentionWindow]

example : ¬ timberOrdinaryRetentionWindow 121 := by
  simp [timberOrdinaryRetentionWindow]

example : ¬ judicialReleaseOfSeizedTimberGate True True True 4 := by
  simp [judicialReleaseOfSeizedTimberGate]

example : seizedTimberMustBeReleased False False True False := by
  simp [seizedTimberMustBeReleased]

example : unauthorizedExportFineRange false true 36425 := by
  simp [unauthorizedExportFineRange]

example : ¬ unauthorizedExportFineRange false true 36424 := by
  simp [unauthorizedExportFineRange]

end QuebecLaw.SustainableForestDevelopment.Provisions208To276
