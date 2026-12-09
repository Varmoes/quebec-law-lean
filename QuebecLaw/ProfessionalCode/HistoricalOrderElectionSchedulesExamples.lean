import QuebecLaw.ProfessionalCode.HistoricalOrderElectionSchedules

namespace QuebecLaw.ProfessionalCode.HistoricalOrderElectionSchedules

example : scheduledClosingTime .medicalTechnologists 945 = 1020 := by rfl
example : scheduledClosingTime .practicalNurses 945 = 945 := by rfl
example : ballotVoteLimit .president 3 = 1 := by rfl
example : ballotVoteLimit (.regionalDirector "Québec") 3 = 3 := by rfl

example : ¬ replacementBallotDeclarationConforms .medicalTechnologists .crossedOut
    True True True True := by
  simp [replacementBallotDeclarationConforms, listedReplacementGround]

example : ¬ replacementBallotDeclarationConforms .practicalNurses .lost
    True True True False := by
  simp [replacementBallotDeclarationConforms, listedReplacementGround]

example : ¬ pollReturnConforms ⟨10, 1, 2, 0, 13⟩ True True True False := by
  simp [pollReturnConforms]

end QuebecLaw.ProfessionalCode.HistoricalOrderElectionSchedules
