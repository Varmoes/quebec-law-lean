import QuebecLaw.CreditAssessment.ComplaintRegulationResponses

namespace QuebecLaw.CreditAssessment.ComplaintRegulationResponses

example : ¬ extensionNoticeCompliant True True True True True 61 := by
  simp [extensionNoticeCompliant]

example : ¬ simplifiedProcessingApplies True (.offer False) := by
  simp [simplifiedProcessingApplies, SettlementOutcome.complainantSatisfied]

example : ¬ officialContactDetailsCompliant True 11 := by simp [officialContactDetailsCompliant]

example : administrativePenaltyMayBeImposed True True .improperAuthorityFileTransfer 2500 := by
  simp [administrativePenaltyMayBeImposed, AdministrativeViolation.amountDollars]

example : ¬ administrativePenaltyMayBeImposed False True .missingRequiredFinalResponse 5000 := by
  simp [administrativePenaltyMayBeImposed]

example : ¬ dealerExempt True True True False := by simp [dealerExempt]
example : ¬ commencedUnderOriginalText 20250630 := by simp [commencedUnderOriginalText]
example : commencedUnderOriginalText 20250701 := by simp [commencedUnderOriginalText]

end QuebecLaw.CreditAssessment.ComplaintRegulationResponses
