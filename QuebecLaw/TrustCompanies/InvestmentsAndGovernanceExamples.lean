import QuebecLaw.TrustCompanies.InvestmentsAndGovernance

namespace QuebecLaw.TrustCompanies.InvestmentsAndGovernance

example : contributedCapitalSource .limitedPartnership = .specialPartnerContributionsToCommonStock :=
  by decide
example : investmentDivisionApplies True True True := by simp [investmentDivisionApplies]
example : ¬ securitiesHoldingExceedsSection68Limits 3000 3000 := by
  simp [securitiesHoldingExceedsSection68Limits]
example : coOwnershipWithinSection68ForbiddenBand 3100 5000 := by
  simp [coOwnershipWithinSection68ForbiddenBand]
example : ¬ coOwnershipWithinSection68ForbiddenBand 3100 5001 := by
  simp [coOwnershipWithinSection68ForbiddenBand]
example : ¬ directorSolidaryLiabilityAttaches True True True := by simp [directorSolidaryLiabilityAttaches]
example : ¬ committeeCompositionComplies 4 2 := by simp [committeeCompositionComplies]
example : ¬ restrictedPartyArmLengthRuleApplies True True False := by
  simp [restrictedPartyArmLengthRuleApplies]

end QuebecLaw.TrustCompanies.InvestmentsAndGovernance
