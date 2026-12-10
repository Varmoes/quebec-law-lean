import QuebecLaw.DepositProtection.InvestmentAndGovernance

open QuebecLaw.DepositProtection.InvestmentAndGovernance

example : investmentPolicyComplies True True True True := by
  simp [investmentPolicyComplies]

example : ¬ investmentExceedsLimits 30 30 30 := by
  simp [investmentExceedsLimits]

example : investmentExceedsLimits 30 30 50 := by
  simp [investmentExceedsLimits]

example : ¬ investmentExceedsLimits 30 30 51 := by
  simp [investmentExceedsLimits]

example : practiceNoticeRequired True False True False := by
  simp [practiceNoticeRequired]

example : ¬ boardHasNonEmployeeMajority 8 4 := by
  simp [boardHasNonEmployeeMajority]

example : committeeCompositionComplies 3 2 := by
  simp [committeeCompositionComplies]

example : ¬ restrictedParty True False False False False False True := by
  simp [restrictedParty]

example : ¬ restrictedContractNeedsBoardApproval False False True := by
  simp [restrictedContractNeedsBoardApproval]
