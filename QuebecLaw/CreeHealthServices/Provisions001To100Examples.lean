import QuebecLaw.CreeHealthServices.Provisions001To100

namespace QuebecLaw.CreeHealthServices.Provisions001To100

example : parentalRecordAccessRefusal True 13 True True False True := by
  simp [parentalRecordAccessRefusal]

example : ¬ parentalRecordAccessRefusal True 14 True True False True := by
  simp [parentalRecordAccessRefusal]

example : parentalRecordAccessRefusal True 14 False False True True := by
  simp [parentalRecordAccessRefusal]

example : ¬ historicalMontrealBoardSize False 18 := by
  simp [historicalMontrealBoardSize]

example : creeCouncilMeetingAndQuorum True 4 4 2 := by
  simp [creeCouncilMeetingAndQuorum]

example : ¬ creeCouncilMeetingAndQuorum True 4 3 3 := by
  simp [creeCouncilMeetingAndQuorum]

example : ¬ interimPublicHealthDirectorDeadline True True True 31 60 false := by
  simp [interimPublicHealthDirectorDeadline]

example : interimPublicHealthDirectorDeadline True True True 31 60 true := by
  simp [interimPublicHealthDirectorDeadline]

end QuebecLaw.CreeHealthServices.Provisions001To100
