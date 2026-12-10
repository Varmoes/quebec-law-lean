import QuebecLaw.LandUsePlanning.Provisions271To315

namespace QuebecLaw.LandUsePlanning.Provisions271To315

example : ¬ ParticipationPolicyReferendumExceptionApplies True True True True := by
  simp [ParticipationPolicyReferendumExceptionApplies]

example : ¬ PlanningProgramBylawVoteSatisfied True 8 4 := by
  simp [PlanningProgramBylawVoteSatisfied]

example : PlanningProgramBylawVoteSatisfied True 8 5 := by
  simp [PlanningProgramBylawVoteSatisfied]

example : ¬ ProgramAbstractBeforeMeetingSatisfied False True True 14 := by
  simp [ProgramAbstractBeforeMeetingSatisfied]

end QuebecLaw.LandUsePlanning.Provisions271To315
