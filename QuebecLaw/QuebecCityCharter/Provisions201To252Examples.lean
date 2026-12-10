import QuebecLaw.QuebecCityCharter.Provisions201To252

namespace QuebecLaw.QuebecCityCharter.Provisions201To252

example : ¬ QuebecCityTransitionCommitteeCompositionSatisfied True True 10 := by
  simp [QuebecCityTransitionCommitteeCompositionSatisfied]

example : ¬ QuebecCityTransitionCommitteeQuorumSatisfied 6 3 := by
  simp [QuebecCityTransitionCommitteeQuorumSatisfied]

example : QuebecCityTransitionGoodFaithOfficialActProceedingBar True True True := by
  simp [QuebecCityTransitionGoodFaithOfficialActProceedingBar]

example : quebecCityFirstGeneralElectionDate = 20011104 := rfl

end QuebecLaw.QuebecCityCharter.Provisions201To252
