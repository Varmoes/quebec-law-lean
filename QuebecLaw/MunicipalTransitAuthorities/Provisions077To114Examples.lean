import QuebecLaw.MunicipalTransitAuthorities.Provisions077To114

namespace QuebecLaw.MunicipalTransitAuthorities.Provisions077To114

example : ¬ schoolBussingContractAuthorized False True := by
  simp [schoolBussingContractAuthorized]

example : ¬ representationWaitPeriodExpired True 59 True := by
  simp [representationWaitPeriodExpired]

example : tenderSelectionNoticesTimely True 21 10 True := by
  simp [tenderSelectionNoticesTimely]

example : ¬ transitAnnualBudgetReserveWithinCap True 151 10000 := by
  simp [transitAnnualBudgetReserveWithinCap]

example : transitSecuritiesLoanComplies True 50 4 6 True True True := by
  simp [transitSecuritiesLoanComplies, historicalTwoThirdsApproval]

example : ¬ transitTemporaryLoanMinisterialApprovalRequired True 90 100 True := by
  simp [transitTemporaryLoanMinisterialApprovalRequired]

end QuebecLaw.MunicipalTransitAuthorities.Provisions077To114
