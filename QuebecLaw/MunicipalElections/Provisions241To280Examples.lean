import QuebecLaw.MunicipalElections.Provisions241To280

namespace QuebecLaw.MunicipalElections.Provisions241To280

example : ¬ SealedBallotBoxDelivery204 True True 60 126 100 := by simp [SealedBallotBoxDelivery204]
example : ¬ OrdinaryPollingTime210 1200 := by simp [OrdinaryPollingTime210]
example : ¬ PollingExtension211 True True 11 10 := by simp [PollingExtension211]
example : ¬ VotingLeave213 True True 239 := by simp [VotingLeave213]
example : ¬ OrdinaryIdentityPanel213_2 True True True False False := by simp [OrdinaryIdentityPanel213_2]
example : ConcurrentElectors214 true 2 := by simp [ConcurrentElectors214]
example : ¬ UninitialledBallotCorrection224 True True False True := by
  simp [UninitialledBallotCorrection224]

end QuebecLaw.MunicipalElections.Provisions241To280
