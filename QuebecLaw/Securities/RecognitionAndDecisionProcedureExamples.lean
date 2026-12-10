import QuebecLaw.Securities.RecognitionAndDecisionProcedure

namespace QuebecLaw.Securities.RecognitionAndDecisionProcedure

example : ¬ mayDispenseWithRepeatHearing True True := by simp [mayDispenseWithRepeatHearing]

example : ¬ mayEstablishRegulatoryPresumption .samePurposeExemption True False False := by
  simp [mayEstablishRegulatoryPresumption]

example : ¬ qualifyingBasisForAbsolutePresumption True True True := by
  simp [qualifyingBasisForAbsolutePresumption]

example : absoluteQuebecPresumption .agreement true true true = some .agreement := by decide

example : deemedInstrumentChange true .cessation = some .cessation := by decide

example : ¬ authorityOwnInitiativeReviewPermitted True False False := by
  simp [authorityOwnInitiativeReviewPermitted]

example : ¬ temporaryDecisionWithoutPriorNoticePermitted 16 True False True := by
  simp [temporaryDecisionWithoutPriorNoticePermitted]

example : ¬ alternativeDecisionWithoutObservationsPermitted .section265Paragraph3
    .foreignAuthorityMeasure False := by simp [alternativeDecisionWithoutObservationsPermitted]

example : requiredDecisionSender .selfRegulatoryOrganizationOrItsSubdelegate =
    .selfRegulatoryOrganization := by decide

end QuebecLaw.Securities.RecognitionAndDecisionProcedure
