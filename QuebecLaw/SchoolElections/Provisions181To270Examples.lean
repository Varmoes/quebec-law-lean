import QuebecLaw.SchoolElections.Provisions181To270

namespace QuebecLaw.SchoolElections.Provisions181To270

private def applicable : Applicability := ⟨True⟩

example : ¬ employeeVotingLeave applicable 239 True True := by
  simp [employeeVotingLeave, applicable]

example : employeeVotingLeave applicable 240 True True := by
  simp [employeeVotingLeave, applicable]

example : ¬ panelIdentificationGate applicable True False True True False False := by
  simp [panelIdentificationGate, applicable]

example : ordinaryVotingAdmission applicable True True True True := by
  simp [ordinaryVotingAdmission, applicable]

example : ¬ writtenVotingAuthorizationGate applicable True False False False := by
  simp [writtenVotingAuthorizationGate, applicable]

example : ballotRejectionGround applicable False False False False False True False := by
  simp [ballotRejectionGround, applicable]

example : closeMarginRecount applicable True 5 100 := by
  simp [closeMarginRecount, applicable]

example : ¬ closeMarginRecount applicable True 6 100 := by
  simp [closeMarginRecount, applicable]

example : ¬ closeMarginRecount applicable True 0 0 := by
  simp [closeMarginRecount, applicable]

example : ¬ recountApplicationTimely applicable 5 := by
  simp [recountApplicationTimely, applicable]

example : ¬ recountApplicantCostDuty applicable True True := by
  simp [recountApplicantCostDuty, applicable]

example : ¬ boardOathTimeliness ⟨False⟩ 10 True True := by
  simp [boardOathTimeliness]

end QuebecLaw.SchoolElections.Provisions181To270
