import QuebecLaw.FinancialSector.AuthorityLiabilityAndFinance

namespace QuebecLaw.FinancialSector.AuthorityLiabilityAndFinance

example : ¬ thirdPartyDefenceProtectionApplies True True True True False := by
  simp [thirdPartyDefenceProtectionApplies]

example : ¬ thirdPartyComplaintAgreementAuthorized False True False True := by
  simp [thirdPartyComplaintAgreementAuthorized]

example : ¬ authorityMayReviewOwnDecision True True False := by
  simp [authorityMayReviewOwnDecision]

example : authorityFiscalYearEndMatches 3 31 := ⟨rfl, rfl⟩

example : assemblyTablingTimely false 60 30 := by
  simp [assemblyTablingTimely]

example : ¬ terminationOrSuspensionDoesNotBarIndemnity True False True False := by
  simp [terminationOrSuspensionDoesNotBarIndemnity]

end QuebecLaw.FinancialSector.AuthorityLiabilityAndFinance
