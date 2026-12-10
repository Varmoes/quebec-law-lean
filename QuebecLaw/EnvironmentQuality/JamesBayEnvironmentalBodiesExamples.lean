import QuebecLaw.EnvironmentQuality.JamesBayEnvironmentalBodies

open QuebecLaw.EnvironmentQuality.JamesBayEnvironmentalBodies

example : advisoryCommitteeVotes true .joint .localIndigenousGovernment = 1 := rfl
example : evaluatingCommitteeVotes .joint .localIndigenousGovernment = 2 := rfl
example : kativikAdvisoryVotes .canada .quebec = 0 := rfl
example : appointmentRotation 6 = (.canada, .quebec) := rfl

example : ¬ advisoryQuorum .joint 7 True True False := by
  simp [advisoryQuorum, committeeQuorum]

example : kativikAdvisoryQuorum .quebec 4 True True False := by
  simp [kativikAdvisoryQuorum, committeeQuorum]

example : kativikSpecialMeetingCallComplies 3 20 True True := by
  simp [kativikSpecialMeetingCallComplies, specialMeetingCallComplies]

example : kativikCommissionVotes true false = 0 := rfl
example : kativikCommissionVotes true true = 1 := rfl

example : ¬ kativikCommissionQuorum 6 1 3 := by
  simp [kativikCommissionQuorum]
