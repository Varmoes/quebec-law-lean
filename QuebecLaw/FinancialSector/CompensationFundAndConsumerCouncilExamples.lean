import QuebecLaw.FinancialSector.CompensationFundAndConsumerCouncil

namespace QuebecLaw.FinancialSector.CompensationFundAndConsumerCouncil

example : ¬ (1263 ∈ civilCodeArticlesApplicableWithAdaptations) := by decide

example : nextYearBudgetTimely (some 20270312) 20270312 False := rfl

example : ¬ publicAdministrationProvisionAppliesToTrustee False True False := by
  simp [publicAdministrationProvisionAppliesToTrustee]

example : ¬ compliantClaimLimits True True := by simp [compliantClaimLimits]

example : ¬ prescriptionSuspendedForFundClaim True True True False := by
  simp [prescriptionSuspendedForFundClaim]

example : ¬ validCouncilComposition 10 True True True := by simp [validCouncilComposition]

example : ¬ mayMakeCouncilRegulationAfterDraft 29 True := by
  simp [mayMakeCouncilRegulationAfterDraft]

example : prohibitsCouncilMemberUse True False True := by simp [prohibitsCouncilMemberUse]

end QuebecLaw.FinancialSector.CompensationFundAndConsumerCouncil
