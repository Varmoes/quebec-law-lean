import QuebecLaw.EnvironmentalEnforcement.Provisions001To049

namespace QuebecLaw.EnvironmentalEnforcement.Provisions001To049

example : ¬ executionNoticeReviewRequestTimely 31 True True := by
  simp [executionNoticeReviewRequestTimely]

example : obstructionAdministrativePenaltyAmountMatches false 2500 := by
  simp [obstructionAdministrativePenaltyAmountMatches]

example : ¬ ordinaryAuthorizationPriorNoticeSatisfied True 14 := by
  simp [ordinaryAuthorizationPriorNoticeSatisfied]

example : ordinaryRepeatFineMultiplierMatches 3 3 := by
  simp [ordinaryRepeatFineMultiplierMatches]

end QuebecLaw.EnvironmentalEnforcement.Provisions001To049
