import QuebecLaw.NorthernVillages.Provisions253To288

namespace QuebecLaw.NorthernVillages.Provisions253To288

example : ¬ annualCompensationBylawAllowed False True True True := by
  simp [annualCompensationBylawAllowed]

example : ¬ charitableUseExemption True False False True True := by
  simp [charitableUseExemption]

example : annualInterestRateAllowed False 500 none := by
  simp [annualInterestRateAllowed]

example : ¬ annualInterestRateAllowed True 601 (some 600) := by
  simp [annualInterestRateAllowed]

example : ¬ collectionRollMayBeCompleted True True False := by
  simp [collectionRollMayBeCompleted]

example : taxPaymentPeriodDays none = 30 := rfl
example : taxPaymentPeriodDays (some 60) = 60 := rfl

example : temporaryLoanAboveThresholdApproval True False 90 100 := by
  simp [temporaryLoanAboveThresholdApproval]

example : ¬ temporaryLoanAboveThresholdApproval True False 91 100 := by
  simp [temporaryLoanAboveThresholdApproval]

example : ¬ regionalLoanAuthorizationAvailable True True False True True := by
  simp [regionalLoanAuthorizationAvailable]

example : ¬ textualSpecialAuditDuty True True True True 4 := by
  simp [textualSpecialAuditDuty]

example : ¬ pecuniaryJudgmentWaitBarsExecution True True True := by
  simp [pecuniaryJudgmentWaitBarsExecution]

example : regionalGovernmentActsAsMunicipality True False True False := by
  simp [regionalGovernmentActsAsMunicipality]

example : ¬ regionalMunicipalBylawMayCommence True False := by
  simp [regionalMunicipalBylawMayCommence]

end QuebecLaw.NorthernVillages.Provisions253To288
