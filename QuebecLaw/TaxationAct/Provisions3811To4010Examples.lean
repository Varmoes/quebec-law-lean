import QuebecLaw.TaxationAct.Provisions3811To4010

namespace QuebecLaw.TaxationAct.Provisions3811To4010

example : corporateQualifiedWageCreditRate 2026 true = 400 := rfl
example : corporateQualifiedWageCreditRate 2027 false = 900 := rfl

example : eligibleInvestmentCreditRatio 225000 1000000 := by
  unfold eligibleInvestmentCreditRatio
  decide

example : ¬ separationBreakdownMinimumDays True 89 := by
  simp [separationBreakdownMinimumDays]

example : minimumTaxRate 2023 = some 1400 := rfl
example : minimumTaxRate 2024 = some 1900 := rfl

example : minimumTaxFormulaScaled 1900 200000 175000 500 0 = 42500000 := by
  decide

example : ¬ inApplicableEdition False (departingPropertyReportingThreshold True 25001) := by
  simp [inApplicableEdition]

end QuebecLaw.TaxationAct.Provisions3811To4010
