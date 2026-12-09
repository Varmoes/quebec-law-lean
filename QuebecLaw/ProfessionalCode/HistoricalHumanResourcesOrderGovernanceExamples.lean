import QuebecLaw.ProfessionalCode.HistoricalHumanResourcesOrderGovernance

namespace QuebecLaw.ProfessionalCode.HistoricalHumanResourcesOrderGovernance

variable (h : VerifiedHistoricalApplicability)

example : ¬ boardQuorum h 9 18 := by simp [boardQuorum]
example : boardQuorum h 10 18 := by simp [boardQuorum]
example : ¬ specialBoardNotice h 47 True True True True := by simp [specialBoardNotice]
example : ¬ boardConflictDuty h True True True False := by simp [boardConflictDuty]
example : waivedExecutiveNotice h True True := by simp [waivedExecutiveNotice]
example : generalAgendaRequest h 2 False False True := by simp [generalAgendaRequest]
example : ¬ generalMeetingQuorum h 39 := by simp [generalMeetingQuorum]

end QuebecLaw.ProfessionalCode.HistoricalHumanResourcesOrderGovernance
