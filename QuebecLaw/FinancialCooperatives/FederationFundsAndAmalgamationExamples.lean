import QuebecLaw.FinancialCooperatives.FederationFundsAndAmalgamation

open QuebecLaw.FinancialCooperatives.FederationFundsAndAmalgamation

example : fundDepositPayable False True False True := by
  simp [fundDepositPayable]

example : ¬ investmentFundShareIssueComplies True False False True := by
  simp [investmentFundShareIssueComplies]

example : ¬ section420BalanceMayPayOtherFederationDebts True False True := by
  simp [section420BalanceMayPayOtherFederationDebts]

example : ¬ freeAnnualReportCopyAvailable True True False := by
  simp [freeAnnualReportCopyAvailable]

example : absorptionLiabilityThresholdMet 100 25 := by
  simp [absorptionLiabilityThresholdMet]

example : ¬ absorptionLiabilityThresholdMet 99 25 := by
  simp [absorptionLiabilityThresholdMet]
