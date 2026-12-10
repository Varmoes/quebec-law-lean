import QuebecLaw.NorthernVillages.Provisions073To108

namespace QuebecLaw.NorthernVillages.Provisions073To108

example : ¬ firstElectionNoticeTimely76 8 := by simp [firstElectionNoticeTimely76]
example : electionByAcclamation80 True 3 3 := by simp [electionByAcclamation80]
example : ¬ mayRestartOnlyOnce83 1 := by simp [mayRestartOnlyOnce83]
example : restartSchedule83 2 7 True 7 := by simp [restartSchedule83]
example : ¬ pollHours86 True 9 21 := by simp [pollHours86]
example : ¬ attendanceWhilePollOpen87 False False True 3 := by simp [attendanceWhilePollOpen87]
example : ballotReject95 False False True False False := by simp [ballotReject95]
example : retentionAnchor97 10 (some 30) = 30 := rfl

end QuebecLaw.NorthernVillages.Provisions073To108
