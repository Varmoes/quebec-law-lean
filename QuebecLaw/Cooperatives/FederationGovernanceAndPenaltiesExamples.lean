import QuebecLaw.Cooperatives.FederationGovernanceAndPenalties

namespace QuebecLaw.Cooperatives.FederationGovernanceAndPenalties

example : ¬ resignationRequirements2321 True False := by simp [resignationRequirements2321]
example : inspectionMembershipContinues2333 True False := by simp [inspectionMembershipContinues2333]
example : ¬ additionalVoteLimit236 6 5 := by simp [additionalVoteLimit236]
example : specialSeatLimit2392 3 9 := by simp [specialSeatLimit2392]
example : ¬ specialSeatLimit2392 4 9 := by simp [specialSeatLimit2392]
example : ¬ priorGazetteNoticeRequired245 True True False := by simp [priorGazetteNoticeRequired245]
example : fineBounds2462 (naturalPersonRate2464 true true) = (15000, 60000) := rfl
example : repeatOffenceMultiplier2463 3 = 3 := rfl
example : additionalFineAvailable2481 True True 8 := by simp [additionalFineAvailable2481]
example : ¬ additionalFineAvailable2481 True True 3 := by simp [additionalFineAvailable2481]

end QuebecLaw.Cooperatives.FederationGovernanceAndPenalties
