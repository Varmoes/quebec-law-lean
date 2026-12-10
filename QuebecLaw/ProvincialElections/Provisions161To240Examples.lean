import QuebecLaw.ProvincialElections.Provisions161To240

namespace QuebecLaw.ProvincialElections.Provisions161To240

private def applicable : Applicability := ⟨True⟩

example : ¬ insufficientCandidatesWithdrawal applicable True True True 1 := by
  simp [insufficientCandidatesWithdrawal, applicable]

example : annualAllowanceProportion applicable 199 100 1 2 9950 := by
  simp [annualAllowanceProportion, applicable]

example : ¬ annualAllowanceProportion applicable 199 100 0 0 0 := by
  simp [annualAllowanceProportion, applicable]

example : partyFirstContributionMatchingTier applicable 2000000 5000000 := by
  simp [partyFirstContributionMatchingTier, applicable]

example : recentPartyMembershipEligibility applicable True True True 500 10 := by
  simp [recentPartyMembershipEligibility, applicable]

example : ¬ recentPartyMembershipEligibility applicable True True True 500 9 := by
  simp [recentPartyMembershipEligibility, applicable]

example : ¬ largeMonetaryContributionInstrument applicable 5001 False False := by
  simp [largeMonetaryContributionInstrument, applicable]

example : earlyJanuaryPriorYearAttribution applicable 20 True True True := by
  simp [earlyJanuaryPriorYearAttribution, applicable]

example : ¬ earlyJanuaryPriorYearAttribution applicable 21 True True True := by
  simp [earlyJanuaryPriorYearAttribution, applicable]

example : electorLoanAndSuretyCeiling applicable 1500000 1000000 := by
  simp [electorLoanAndSuretyCeiling, applicable]

example : ordinaryAuditReimbursement applicable 100000 20000 20000 := by
  simp [ordinaryAuditReimbursement, applicable]

example : ¬ ordinaryContributionCap ⟨False⟩ 0 := by
  simp [ordinaryContributionCap]

end QuebecLaw.ProvincialElections.Provisions161To240
