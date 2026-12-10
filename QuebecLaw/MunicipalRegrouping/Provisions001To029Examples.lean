import QuebecLaw.MunicipalRegrouping.Provisions001To029

namespace QuebecLaw.MunicipalRegrouping.Provisions001To029

example : historicalRegroupingUnitJointPetitionSupportSatisfied True 19881231 3 6 50 100 := by
  simp [historicalRegroupingUnitJointPetitionSupportSatisfied, historicalMunicipalRegroupingScope]

example : ¬ historicalRegroupingUnitJointPetitionSupportSatisfied True 19890101 3 6 50 100 := by
  simp [historicalRegroupingUnitJointPetitionSupportSatisfied, historicalMunicipalRegroupingScope]

example : ¬ historicalRegroupingElectionNoticeDeferralAvailable True 19800101 True True 7 := by
  simp [historicalRegroupingElectionNoticeDeferralAvailable]

end QuebecLaw.MunicipalRegrouping.Provisions001To029
