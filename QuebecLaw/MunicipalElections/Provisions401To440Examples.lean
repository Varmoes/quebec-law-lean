import QuebecLaw.MunicipalElections.Provisions401To440

namespace QuebecLaw.MunicipalElections.Provisions401To440

example : ¬ lateTermByElectionOrderMayBeMade 16 True := by
  simp [lateTermByElectionOrderMayBeMade]

example : electionLeaveStart 4 7 = 7 := by decide

example : ¬ earlyElectionLeaveTerminationNoticeTimely true 29 := by
  simp [earlyElectionLeaveTerminationNoticeTimely]

example : ¬ qualifyingLoanDisclosable 2000 True := by
  simp [qualifyingLoanDisclosable]

example : councilSittingAttendanceRightLost 10 True := by
  simp [councilSittingAttendanceRightLost]

example : ¬ pecuniaryInterestSittingConductComplies True True True True False := by
  simp [pecuniaryInterestSittingConductComplies]

end QuebecLaw.MunicipalElections.Provisions401To440
