import QuebecLaw.QuebecCityCharter.Provisions001To050

namespace QuebecLaw.QuebecCityCharter.Provisions001To050

example : citySucceedsToPredecessor "Communauté urbaine de Québec" 20011231 := by
  unfold citySucceedsToPredecessor
  decide

example : executiveCommitteeComposition True 9 := by simp [executiveCommitteeComposition]
example : ¬ executiveCommitteeComposition True 10 := by simp [executiveCommitteeComposition]
example : ¬ executiveContractThresholdGate 100 100 := by simp [executiveContractThresholdGate]
example : twoThirdsForDelegationChange 14 21 := by simp [twoThirdsForDelegationChange]
example : ¬ twoThirdsForDelegationChange 13 21 := by simp [twoThirdsForDelegationChange]
example : wardCouncilApplicationGate 300 True True := by simp [wardCouncilApplicationGate]
example : ¬ wardCouncilApplicationGate 299 True True := by simp [wardCouncilApplicationGate]
example : wardPollVoterGate True False False True := by simp [wardPollVoterGate]
example : ¬ wardPollVoterGate True True False False := by simp [wardPollVoterGate]

end QuebecLaw.QuebecCityCharter.Provisions001To050
