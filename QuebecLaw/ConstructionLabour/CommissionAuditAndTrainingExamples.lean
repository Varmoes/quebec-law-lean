import QuebecLaw.ConstructionLabour.CommissionAuditAndTraining

namespace QuebecLaw.ConstructionLabour

example : directiveTablingDeadline 40 none = 55 := rfl
example : directiveTablingDeadline 40 (some 100) = 115 := rfl

example : ¬ directiveInForce none 100 := by simp [directiveInForce]

example : ¬ auditTeamAdministrationReportingComplies True True := by
  simp [auditTeamAdministrationReportingComplies]

example : ¬ presumedCommissionIgnorance True True True := by
  simp [presumedCommissionIgnorance]

example : trainingCommitteeSize = 12 := rfl

example : ¬ substituteAttendanceAllowed True False := by simp [substituteAttendanceAllowed]

example : initialTrainingCommitteeNoticeTimely 10 40 := by
  simp [initialTrainingCommitteeNoticeTimely]

example : ¬ initialTrainingCommitteeNoticeTimely 10 41 := by
  simp [initialTrainingCommitteeNoticeTimely]

example : trainingCommitteeQuorum True 4 3 := by simp [trainingCommitteeQuorum]

example : ¬ trainingCommitteeQuorum False 3 3 := by simp [trainingCommitteeQuorum]

example : ¬ trainingCommitteeVoteValid 6 3 False := by simp [trainingCommitteeVoteValid]

example : trainingCommitteeVoteValid 6 4 False := by simp [trainingCommitteeVoteValid]

example : ¬ prohibitedTrainingMemberEmployment True True True := by
  simp [prohibitedTrainingMemberEmployment]

example : trainingCommitteeReimbursementDue True True := by
  simp [trainingCommitteeReimbursementDue]

end QuebecLaw.ConstructionLabour
