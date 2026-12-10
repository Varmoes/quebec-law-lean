import QuebecLaw.ProvincialElections.Provisions581To670

namespace QuebecLaw.ProvincialElections.Provisions581To670

private def applicable : Applicability := ⟨True⟩

example : ¬ ordinaryPollAdmission applicable True True False True := by
  simp [ordinaryPollAdmission, applicable]

example : pollingHoursExtension applicable False True False := by
  simp [pollingHoursExtension, applicable]

example : ¬ ordinaryBallotRejectionGround applicable False True True False False False
    False False False False := by
  simp [ordinaryBallotRejectionGround, applicable]

example : ¬ envelopeBallotCancellation applicable True False True := by
  simp [envelopeBallotCancellation, applicable]

example : runnerUpNarrowMarginRecount applicable True 1 1000 := by
  simp [runnerUpNarrowMarginRecount, applicable]

example : ¬ runnerUpNarrowMarginRecount applicable True 2 1000 := by
  simp [runnerUpNarrowMarginRecount, applicable]

example : ¬ judicialRecountApplicationProcedure applicable True True True 5 := by
  simp [judicialRecountApplicationProcedure, applicable]

example : candidateRecountReimbursement applicable True 5000000 2000000 2000000 := by
  simp [candidateRecountReimbursement, applicable]

example : nominationMeetingExpenseExclusion applicable True True 400000 := by
  simp [nominationMeetingExpenseExclusion, applicable]

example : ¬ nominationMeetingExpenseExclusion applicable True True 400001 := by
  simp [nominationMeetingExpenseExclusion, applicable]

example : ¬ deputyAgentExpenseAuthority applicable True True False 800 400 := by
  simp [deputyAgentExpenseAuthority, applicable]

example : ¬ oathRefusalBarsBallot ⟨False⟩ True := by
  simp [oathRefusalBarsBallot]

end QuebecLaw.ProvincialElections.Provisions581To670
