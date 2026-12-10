import QuebecLaw.FinancialCooperatives.CreditUnionBoardsAndCommittees

namespace QuebecLaw.FinancialCooperatives.CreditUnionBoardsAndCommittees

example : ¬ boardSizeValid 16 True := by simp [boardSizeValid]
example : ¬ directorMeetingQuorum 4 8 none := by simp [directorMeetingQuorum]
example : directorMeetingQuorum 4 8 (some 4) := by simp [directorMeetingQuorum]
example : ¬ executiveCommitteeCompositionComplies 3 5 True True True := by
  simp [executiveCommitteeCompositionComplies]
example : federationMemberFinancialReportSection .french = 135 := rfl
example : federationMemberFinancialReportSection .english = 133 := rfl
example : ¬ provisionalSuspensionWithoutNoticePermitted 11 True := by
  simp [provisionalSuspensionWithoutNoticePermitted]
example : ¬ suspensionReportingComplies 5 True True False := by simp [suspensionReportingComplies]
example : ethicsBreachNoticeRecipient false = .authority := by decide

end QuebecLaw.FinancialCooperatives.CreditUnionBoardsAndCommittees
