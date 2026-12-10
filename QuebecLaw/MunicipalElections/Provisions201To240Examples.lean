import QuebecLaw.MunicipalElections.Provisions201To240

namespace QuebecLaw.MunicipalElections.Provisions201To240

example : ¬ publicityBreakdownRequired True 100000 := by
  simp [publicityBreakdownRequired]

example : publicityBreakdownRequired True 100001 := by
  simp [publicityBreakdownRequired]

example : ¬ soleCandidateElectionRequired True False True := by
  simp [soleCandidateElectionRequired]

example : pollReminderRequired 20000 := by simp [pollReminderRequired]

example : ¬ returningOfficeMinimumHours 570 809 := by simp [returningOfficeMinimumHours]

example : returningOfficeMinimumHours 570 810 := by simp [returningOfficeMinimumHours]

example : ¬ ballotNumberingSatisfied True True 42 43 := by
  simp [ballotNumberingSatisfied]

end QuebecLaw.MunicipalElections.Provisions201To240
