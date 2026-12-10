import QuebecLaw.MunicipalContracts.SupplyAmendments2026

namespace QuebecLaw.MunicipalContracts.SupplyAmendments2026

example : ¬ deletesIntergovernmentalAgreementDefinition 20260331 := by
  simp [deletesIntergovernmentalAgreementDefinition, started, commencementDate]

example : section8Year 20260303 = 2026 := rfl
example : section8Year 20260304 = 2027 := rfl

example : openTenderIncreaseRequired 20260401 True True ⟨True, False, False⟩ := by
  simp [openTenderIncreaseRequired, started, commencementDate]

example : ¬ openTenderIncreaseRequired 20260401 True True ⟨True, False, True⟩ := by
  simp [openTenderIncreaseRequired]

example : increaseTermsComply 2500 True True := by simp [increaseTermsComply]
example : ¬ increaseTermsComply 2501 True True := by simp [increaseTermsComply]
example : scaledComparisonPrice 10000 1000 = 110000000 := rfl

example : writtenInvitationRestrictionApplies 20260401 True True := by
  simp [writtenInvitationRestrictionApplies, started, commencementDate]

example : writtenInvitationRecipientEligible ⟨False, False, True⟩ := by
  simp [writtenInvitationRecipientEligible]

example : ¬ writtenInvitationRecipientEligible ⟨True, False, False⟩ := by
  simp [writtenInvitationRecipientEligible]

end QuebecLaw.MunicipalContracts.SupplyAmendments2026
