import QuebecLaw.PrivateSectorPrivacy.DisagreementAndCourtReview

namespace QuebecLaw.PrivateSectorPrivacy.DisagreementAndCourtReview

example : refusalDisagreementTimely True False True := by
  simp [refusalDisagreementTimely]

example : ¬ holderBearsRectificationBurden True True := by
  simp [holderBearsRectificationBurden]

example : mayCorrectCommissionDecision True False False True True False := by
  simp [mayCorrectCommissionDecision]

example : commissionDecisionEnforceable False True False False True := by
  simp [commissionDecisionEnforceable]

example : ¬ interlocutoryLeaveFilingComplies 11 True True True True := by
  simp [interlocutoryLeaveFilingComplies]

example : ¬ executionStayedAutomatically True True False := by
  simp [executionStayedAutomatically]

end QuebecLaw.PrivateSectorPrivacy.DisagreementAndCourtReview
