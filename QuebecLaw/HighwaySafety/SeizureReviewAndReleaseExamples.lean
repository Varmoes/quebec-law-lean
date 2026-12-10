import QuebecLaw.HighwaySafety.SeizureReviewAndRelease

namespace QuebecLaw.HighwaySafety.SeizureReviewAndRelease

example : ¬ judicialEarlyReleaseGround True False True True True := by
  unfold judicialEarlyReleaseGround
  decide

example : judicialEarlyReleaseGround False False False True False := by
  unfold judicialEarlyReleaseGround
  decide

example : ¬ aboveThresholdSaleAvailable 500000 500000 10 10 True True True := by
  unfold aboveThresholdSaleAvailable
  decide

example : atOrBelowThresholdDisposalAvailable 500000 500000 5 True True := by
  unfold atOrBelowThresholdDisposalAvailable
  decide

example : allocationPrecedes .towingAndImpounding .societeCharges := by
  unfold allocationPrecedes proceedsPriority
  decide

example : ¬ allocationPrecedes .hypothecaryClaims .priorClaims := by
  unfold allocationPrecedes proceedsPriority
  decide

example : ¬ identificationNumberRequired True False True 900 := by
  unfold identificationNumberRequired
  decide

example : identificationNumberRequired True False True 901 := by
  unfold identificationNumberRequired
  decide

end QuebecLaw.HighwaySafety.SeizureReviewAndRelease
