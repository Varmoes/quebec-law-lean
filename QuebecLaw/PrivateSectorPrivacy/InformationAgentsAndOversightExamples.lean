import QuebecLaw.PrivateSectorPrivacy.InformationAgentsAndOversight

namespace QuebecLaw.PrivateSectorPrivacy.InformationAgentsAndOversight

example : ¬ registrationChangeNoticeComplies True True 31 := by
  simp [registrationChangeNoticeComplies]

example : ¬ agentDestructionRequired True True True := by simp [agentDestructionRequired]

example : ¬ staffMayExerciseDelegatedPower True "81.3" := by
  simp [staffMayExerciseDelegatedPower, staffDelegationSections]

example : incidentOrderMayIssue True True False True := by simp [incidentOrderMayIssue]

end QuebecLaw.PrivateSectorPrivacy.InformationAgentsAndOversight
