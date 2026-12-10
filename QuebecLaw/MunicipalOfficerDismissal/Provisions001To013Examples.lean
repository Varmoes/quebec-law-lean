import QuebecLaw.MunicipalOfficerDismissal.Provisions001To013

namespace QuebecLaw.MunicipalOfficerDismissal.Provisions001To013

example : dismissalVoteGate True 19901218 True 6 8 := by
  simp [dismissalVoteGate, historicalScope]

example : ¬ dismissalVoteGate True 19901218 True 5 8 := by
  simp [dismissalVoteGate, historicalScope]

example : ¬ dismissalVoteGate True 19921218 True 8 8 := by
  simp [dismissalVoteGate, historicalScope]

example : ¬ dismissalVoteGate False 19901218 True 8 8 := by
  simp [dismissalVoteGate, historicalScope]

example : ¬ defaultMunicipalityDefinition True 19901218 True 50000 := by
  simp [defaultMunicipalityDefinition, historicalScope]

example : ¬ voluntaryCoverageBylawGate True 19901218 True True False := by
  simp [voluntaryCoverageBylawGate, historicalScope]

end QuebecLaw.MunicipalOfficerDismissal.Provisions001To013
