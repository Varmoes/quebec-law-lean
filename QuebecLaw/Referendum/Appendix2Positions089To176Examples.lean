import QuebecLaw.Referendum.Appendix2Positions089To176

namespace QuebecLaw.Referendum.Appendix2Positions089To176

private def verified : Applicability := ⟨True, True, True⟩

example : detentionElectorListProtected verified True := by
  simp [detentionElectorListProtected, verified, Applicability.verified]

example : ¬ pollingOfficerRecommendations verified True False True True := by
  simp [pollingOfficerRecommendations, verified, Applicability.verified]

example : pollingOfficerRecommendations verified False False True True := by
  simp [pollingOfficerRecommendations, verified, Applicability.verified]

example : ¬ electorPollSecrecy verified True True := by
  simp [electorPollSecrecy, verified, Applicability.verified]

example : expandedReferendumDefinitionsApply verified 421 := by
  simp [expandedReferendumDefinitionsApply, verified, Applicability.verified]

example : ¬ expandedReferendumDefinitionsApply verified 422 := by
  simp [expandedReferendumDefinitionsApply, verified, Applicability.verified]

example : meetingCostExcluded verified False 60000 := by
  simp [meetingCostExcluded, verified, Applicability.verified]

example : ¬ meetingCostExcluded verified False 60001 := by
  simp [meetingCostExcluded, verified, Applicability.verified]

example : ¬ advertisingAgencyExpense ⟨False, True, True⟩ True 1 500 := by
  simp [advertisingAgencyExpense, Applicability.verified]

end QuebecLaw.Referendum.Appendix2Positions089To176
